#!/usr/bin/env bash
# build_tools.sh -- build open-source Verilator and a bare-metal RISC-V GCC
# toolchain into this folder (no root, nothing outside tools/).
#
# Run it with bash:
#   bash tools/build_tools.sh check     # pre-flight only: tools, disk, network
#   bash tools/build_tools.sh start     # build in the background, detached
#   bash tools/build_tools.sh status    # what is done, what is running
#   bash tools/build_tools.sh log       # follow the progress log
#   bash tools/build_tools.sh run       # build in the foreground
#
# Layout it creates under tools/:
#   src/      upstream sources (deleted after a successful build unless KEEP_SRC=1)
#   install/  the finished tools; install/bin goes on your PATH (see env.sh)
#   logs/     progress.log plus one log per stage
#   .stamps/  one file per finished stage, so a re-run resumes instead of restarting
#
# Settings (override on the command line, e.g.  JOBS=4 bash tools/build_tools.sh start):
#   JOBS              parallel make jobs (default: number of cores, at most 8)
#   VERILATOR_REF     branch or tag of Verilator to build (default: stable = latest release)
#   RISCV_REF         release tag of riscv-gnu-toolchain (default: its default branch;
#                     set a tag to pin; the commit actually used is recorded either way)
#   RISCV_ARCH/ABI    target of the C library (default rv32i / ilp32, matching our core)
#   SHALLOW           1 = shallow submodule clones (smaller, default); 0 = full history
#   MIN_FREE_GB       refuse to start with less free space than this (default 15)
#   KEEP_SRC          1 = keep src/ after the build
#   TOOLSET           bin directory of a newer GCC to put first on the PATH, needed if the
#                     default g++ is older than 10, e.g.
#                     env TOOLSET=/path/to/newer/gcc/bin bash tools/build_tools.sh start
#   PYTHON3           Python 3.8 or newer for building Verilator (its code generator
#                     needs it), e.g. env PYTHON3=/path/to/python3 ...

set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SELF="$HERE/$(basename "${BASH_SOURCE[0]}")"
SRC="$HERE/src"
PREFIX="$HERE/install"
LOGS="$HERE/logs"
STAMPS="$HERE/.stamps"
PIDFILE="$HERE/.pid"

VERILATOR_URL="${VERILATOR_URL:-https://github.com/verilator/verilator.git}"
VERILATOR_REF="${VERILATOR_REF:-stable}"
RISCV_URL="${RISCV_URL:-https://github.com/riscv-collab/riscv-gnu-toolchain.git}"
RISCV_REF="${RISCV_REF:-}"
RISCV_ARCH="${RISCV_ARCH:-rv32i}"
RISCV_ABI="${RISCV_ABI:-ilp32}"
SHALLOW="${SHALLOW:-1}"
MIN_FREE_GB="${MIN_FREE_GB:-15}"
KEEP_SRC="${KEEP_SRC:-0}"
if [ -z "${JOBS:-}" ]; then
  JOBS="$(nproc 2>/dev/null || echo 4)"
  [ "$JOBS" -gt 8 ] && JOBS=8
fi

TOOLSET="${TOOLSET:-}"
if [ -n "$TOOLSET" ]; then
  [ -x "$TOOLSET/g++" ] || { echo "TOOLSET=$TOOLSET has no g++"; exit 1; }
  export PATH="$TOOLSET:$PATH"
fi

mkdir -p "$SRC" "$PREFIX" "$LOGS" "$STAMPS"

say() { printf '%s  %s\n' "$(date '+%F %T')" "$*" | tee -a "$LOGS/progress.log"; }

# ---------------------------------------------------------------- pre-flight
preflight() {
  local bad=0 t
  say "pre-flight: checking build prerequisites"
  for t in git gcc g++ make perl python3 flex bison autoconf automake gawk tar; do
    if command -v "$t" >/dev/null 2>&1; then
      printf '  ok      %s\n' "$t"
    else
      printf '  MISSING %s (required)\n' "$t"; bad=1
    fi
  done
  for t in makeinfo gperf bc patch libtoolize xz bzip2; do
    if command -v "$t" >/dev/null 2>&1; then
      printf '  ok      %s\n' "$t"
    else
      printf '  missing %s (recommended; the toolchain build may fail without it)\n' "$t"
    fi
  done

  local cxx=g++
  if command -v "$cxx" >/dev/null 2>&1; then
    local v major
    v="$("$cxx" -dumpfullversion 2>/dev/null || "$cxx" -dumpversion)"
    major="${v%%.*}"
    printf '  host C++ compiler: %s %s\n' "$cxx" "$v"
    if [ "$major" -lt 10 ] 2>/dev/null; then
      echo "  WARNING  compiler older than GCC 10. Verilator's --timing mode needs C++20"
      echo "           coroutines. Put a newer GCC first on the PATH, e.g."
      echo "           env TOOLSET=/path/to/newer/gcc/bin bash $0 start"
    fi
  fi

  local py="${PYTHON3:-python3}"
  printf '  python for the Verilator build: %s (%s)\n' "$py" \
    "$("$py" -c 'import sys;print("%d.%d"%sys.version_info[:2])' 2>/dev/null || echo unusable)"
  if ! "$py" -c 'import sys;sys.exit(0 if sys.version_info>=(3,8) else 1)' 2>/dev/null; then
    echo "  FAIL     Verilator needs Python 3.8 or newer. Pick one, e.g."
    echo "           env PYTHON3=/path/to/python3 bash $0 start"
    bad=1
  fi

  local free_kb need_kb
  free_kb="$(df -Pk "$HERE" | awk 'NR==2{print $4}')"
  need_kb=$((MIN_FREE_GB * 1024 * 1024))
  printf '  free space here: %d GB (need %d GB)\n' $((free_kb / 1024 / 1024)) "$MIN_FREE_GB"
  [ "$free_kb" -ge "$need_kb" ] || { echo "  NOT ENOUGH DISK SPACE"; bad=1; }

  echo "  checking network (git ls-remote, 30 s limit each)..."
  if timeout 30 git ls-remote --exit-code --heads "$VERILATOR_URL" "$VERILATOR_REF" >/dev/null 2>&1 \
     || timeout 30 git ls-remote --exit-code --tags "$VERILATOR_URL" "$VERILATOR_REF" >/dev/null 2>&1; then
    echo "  ok       verilator repository reachable and ref '$VERILATOR_REF' exists"
  else
    echo "  FAIL     cannot reach $VERILATOR_URL (or ref '$VERILATOR_REF' not found)."
    echo "           If this machine needs a proxy: export https_proxy=http://host:port"
    bad=1
  fi
  if timeout 30 git ls-remote --exit-code --heads "$RISCV_URL" >/dev/null 2>&1; then
    echo "  ok       riscv-gnu-toolchain repository reachable"
  else
    echo "  FAIL     cannot reach $RISCV_URL"; bad=1
  fi

  if [ "$bad" -ne 0 ]; then
    say "pre-flight FAILED; fix the items above and re-run"
    return 1
  fi
  say "pre-flight passed"
}

# ------------------------------------------------------------------- stages
build_verilator() {
  local d="$SRC/verilator"
  if [ ! -d "$d/.git" ]; then
    git clone --depth 1 --branch "$VERILATOR_REF" "$VERILATOR_URL" "$d"
  fi
  cd "$d"
  git rev-parse HEAD > "$STAMPS/verilator.commit"
  unset VERILATOR_ROOT || true
  if [ -n "${PYTHON3:-}" ]; then export PYTHON3; fi
  make distclean >/dev/null 2>&1 || true   # drop leftovers of an earlier failed attempt
  # help2man only writes man pages, which we do not need, but the stock makefile
  # fails without it. Put a stand-in that writes a one-line man page first on the PATH
  # for this stage only.
  mkdir -p "$HERE/stub"
  cat > "$HERE/stub/help2man" <<'STUB'
#!/bin/sh
out=""
while [ $# -gt 0 ]; do
  case "$1" in -o) out="$2"; shift ;; esac
  shift
done
[ -n "$out" ] && printf '.TH STUB 1\n.SH NAME\nstub \\- man page skipped (help2man not installed)\n' > "$out"
exit 0
STUB
  chmod +x "$HERE/stub/help2man"
  command -v help2man >/dev/null 2>&1 || export PATH="$HERE/stub:$PATH"
  autoconf
  ./configure --prefix="$PREFIX"
  make -j"$JOBS"
  make install
}

build_riscv() {
  local d="$SRC/riscv-gnu-toolchain"
  if [ ! -d "$d/.git" ]; then
    if [ -n "$RISCV_REF" ]; then
      git clone --depth 1 --branch "$RISCV_REF" "$RISCV_URL" "$d"
    else
      git clone --depth 1 "$RISCV_URL" "$d"
    fi
  fi
  cd "$d"
  git rev-parse HEAD > "$STAMPS/riscv.commit"
  if [ "$SHALLOW" = "1" ]; then
    git submodule update --init --recursive --depth 1 --jobs "$JOBS"
  else
    git submodule update --init --recursive --jobs "$JOBS"
  fi
  ./configure --prefix="$PREFIX" --with-arch="$RISCV_ARCH" --with-abi="$RISCV_ABI"
  make -j"$JOBS"
}

verify_tools() {
  export PATH="$PREFIX/bin:$PATH"
  local tmp; tmp="$(mktemp -d)"
  cd "$tmp"

  echo "--- verilator"
  verilator --version
  cat > t.sv <<'EOF'
module t;
  initial begin
    #1 $display("verilator smoke test ok");
    $finish;
  end
endmodule
EOF
  verilator --binary --timing -Wno-fatal t.sv -Mdir obj >/dev/null
  ./obj/Vt

  echo "--- riscv gcc"
  local gccs=( "$PREFIX"/bin/riscv*-unknown-elf-gcc )
  [ -x "${gccs[0]}" ] || { echo "no riscv*-unknown-elf-gcc found in $PREFIX/bin"; return 1; }
  local gcc="${gccs[0]}"
  "$gcc" --version | head -1
  # no multiply instruction in RV32I: forces a libgcc helper, so this also
  # proves the rv32i libgcc was built and links
  printf 'int main(void){ volatile int x = 6; return x * 7; }\n' > t.c
  "$gcc" -march="$RISCV_ARCH" -mabi="$RISCV_ABI" -nostdlib -nostartfiles \
         -Wl,-e,main -o t.elf t.c -lgcc
  "${gcc%gcc}objdump" -f t.elf | sed -n '2,3p'
  echo "riscv smoke test ok"
  cd / && rm -rf "$tmp"
}

# run one stage once; skip it if its stamp exists; log to logs/<name>.log
stage() {
  local name="$1" fn="$2"
  if [ -f "$STAMPS/$name.done" ]; then
    say "stage $name: already done, skipping"
    return 0
  fi
  say "stage $name: started (log: logs/$name.log)"
  # Not inside an `if`: bash ignores `set -e` in a condition, which would let a
  # failed configure/make carry on silently. Capture the status explicitly.
  local rc=0
  set +e
  ( set -e; "$fn" ) > "$LOGS/$name.log" 2>&1
  rc=$?
  set -e
  if [ "$rc" -eq 0 ]; then
    date '+%F %T' > "$STAMPS/$name.done"
    say "stage $name: finished"
  else
    say "stage $name: FAILED; last lines of logs/$name.log:"
    tail -n 25 "$LOGS/$name.log" | sed 's/^/    | /' | tee -a "$LOGS/progress.log"
    return 1
  fi
}

write_env_and_versions() {
  # Verilator compiles the simulators it generates with the g++ it was configured
  # with, so a newer host GCC chosen via TOOLSET must stay on the PATH at use time.
  local ts_sh=""
  if [ -n "$TOOLSET" ]; then
    ts_sh="export PATH=\"$TOOLSET:\$PATH\""
  fi
  cat > "$HERE/env.sh" <<EOF
# source this from bash:  . tools/env.sh
export PATH="$PREFIX/bin:\$PATH"
$ts_sh
EOF
  {
    echo "Tools built by tools/build_tools.sh on $(date '+%F %T')"
    echo "host compiler : $(g++ --version | head -1)"
    echo "jobs          : $JOBS"
    echo "verilator     : ref=$VERILATOR_REF commit=$(cat "$STAMPS/verilator.commit" 2>/dev/null)"
    echo "                $("$PREFIX/bin/verilator" --version 2>/dev/null)"
    echo "riscv-gnu-tc  : ref=${RISCV_REF:-default-branch} commit=$(cat "$STAMPS/riscv.commit" 2>/dev/null)"
    echo "                arch=$RISCV_ARCH abi=$RISCV_ABI"
    local g=( "$PREFIX"/bin/riscv*-unknown-elf-gcc )
    if [ -x "${g[0]}" ]; then
      echo "                $("${g[0]}" --version | head -1)  (${g[0]##*/})"
    fi
  } > "$HERE/VERSIONS.txt"
}

do_run() {
  preflight
  stage verilator build_verilator
  stage riscv     build_riscv
  stage verify    verify_tools
  write_env_and_versions
  if [ "$KEEP_SRC" != "1" ]; then
    say "cleaning src/ (set KEEP_SRC=1 to keep it)"
    rm -rf "$SRC"
  fi
  say "ALL DONE. Put the tools on your PATH:  . $HERE/env.sh"
  say "versions recorded in $HERE/VERSIONS.txt"
}

# --------------------------------------------------------------- commands
case "${1:-}" in
  check)
    preflight ;;
  start)
    if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
      echo "already running (pid $(cat "$PIDFILE")); use: bash $SELF status"; exit 1
    fi
    if command -v setsid >/dev/null 2>&1; then
      setsid nohup bash "$SELF" run > "$LOGS/run.out" 2>&1 < /dev/null &
    else
      nohup bash "$SELF" run > "$LOGS/run.out" 2>&1 < /dev/null &
    fi
    echo $! > "$PIDFILE"
    echo "started in the background (pid $!)."
    echo "  progress : bash $SELF status"
    echo "  follow   : bash $SELF log"
    echo "  Expect roughly 5-15 min for Verilator and 30-90 min for the toolchain." ;;
  run)
    do_run ;;
  status)
    if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
      echo "RUNNING (pid $(cat "$PIDFILE"))"
    else
      echo "not running"
    fi
    echo "finished stages:"; ls "$STAMPS"/*.done 2>/dev/null | sed 's|.*/||; s|\.done||; s|^|  |' || true
    echo "last progress lines:"; tail -n 8 "$LOGS/progress.log" 2>/dev/null | sed 's/^/  /' || true ;;
  log)
    tail -n 30 -f "$LOGS/progress.log" ;;
  *)
    sed -n '2,13p' "$SELF"; exit 2 ;;
esac
