#!/usr/bin/env bash
# Record a waveform of one run, to look at in a waveform viewer.
#   bash sim/waves.sh <run> [vcd|fst] [extra +plusargs ...]
# <run> is one of
#   hello                the C program that prints "hello, world" on the whole SoC
#   mmio                 the whole-SoC test that stores to memory and touches the UART and GPIO
#   bridge               the AHB-to-APB bridge on its own (the testbench of Chapter 7)
#   asm:<name>           an assembly test from sw/asm/<name>.S on the bare core   (extra: +stall_pct=30 +seed=1)
#   soc:<name>           a whole-SoC assembly test from sw/soc/<name>.S             (extra: the plusargs that
#                        sim/run_tests.sh gives that test, for example  +loopback  or  +gpio_ext=0a)
#   c:<name>             a C program from sw/c/<name>.c on the whole SoC
#   tb:<testbench>       one of the unit testbenches in tb/, for example  tb:tb_ch3_pipeline  or
#                        tb:tb_jal_stall +stall_at=3
# In asm:, soc:, c: and tb: the name may also be the path of a file of your own (anything with a / in it or the
# right ending: .S, .c, .sv), for example  asm:lab04/lab04.S  or  tb:lab02/tb_imm_alu_xori.sv .
# The recording is then named after the file.
# The second word picks the file format (default fst; fst files are far smaller than vcd).
# The result is written to sim/waves/<run>.<fst|vcd> (a colon in <run> becomes an underscore).
# HELLOSOC_RTL=<dir> records a modified copy of the design; HELLOSOC_TB=<dir> and HELLOSOC_SW=<dir> use modified copies
# of the tb/ and sw/ folders; HELLOSOC_WAVES=<dir> writes the recording somewhere else than sim/waves.
set -eu
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$HERE/../tools/env.sh"
WHAT="${1:?usage: bash sim/waves.sh <run> [vcd|fst] [+plusargs ...]   (see the top of this file)}"
FMT="${2:-fst}"; [ $# -ge 2 ] && shift 2 || shift 1
EXTRA=("$@")
RTLDIR="${HELLOSOC_RTL:-$HERE/../rtl}"
NAME="${WHAT//:/_}"; case "$WHAT" in tb:*) NAME="${WHAT#tb:}";; esac
OUT="${HELLOSOC_WAVES:-$HERE/waves}"; mkdir -p "$OUT"
WORK="$(mktemp -d "${TMPDIR:-/tmp}/hellosoc_waves.XXXXXX")"; trap 'rm -rf "$WORK"' EXIT
case "$FMT" in vcd) TRACE="--trace";; fst) TRACE="--trace-fst";; *) echo "format must be vcd or fst"; exit 1;; esac
T="${HELLOSOC_TB:-$HERE/../tb}"; S="${HELLOSOC_SW:-$HERE/../sw}"
case "$WHAT" in
  hello)  bash "$S/build_c.sh" "$S/c/hello.c" >/dev/null
          TOP=tb_soc; TB="$T/tb_soc.sv"
          ARGS=("+hex=$S/build/hello.imem.hex" "+dhex=$S/build/hello.dmem.hex" "+dmem_fill=a5a5a5a5" "+expect_uart=hello, world"$'\n');;
  mmio)   LD=link_soc.ld bash "$S/build_asm.sh" "$S/soc/soc_mmio.S" >/dev/null
          TOP=tb_soc; TB="$T/tb_soc.sv"
          ARGS=("+hex=$S/build/soc_mmio.hex" "+gpio_ext=c0" "+expect_uart=OK"$'\n');;
  bridge) TOP=tb_bridge; TB="$T/tb_bridge.sv"; ARGS=();;
  asm:*)  a="${WHAT#asm:}"; case "$a" in */*|*.S) f="$a"; n="$(basename "$a" .S)";; *) f="$S/asm/$a.S"; n="$a";; esac
          NAME="asm_$n"; bash "$S/build_asm.sh" "$f" >/dev/null
          TOP=tb_core_asm; TB="$T/tb_core_asm.sv"; ARGS=("+hex=$S/build/$n.hex");;
  soc:*)  a="${WHAT#soc:}"; case "$a" in */*|*.S) f="$a"; n="$(basename "$a" .S)";; *) f="$S/soc/$a.S"; n="$a";; esac
          NAME="soc_$n"; LD=link_soc.ld bash "$S/build_asm.sh" "$f" >/dev/null
          TOP=tb_soc; TB="$T/tb_soc.sv"; ARGS=("+hex=$S/build/$n.hex");;
  c:*)    a="${WHAT#c:}"; case "$a" in */*|*.c) f="$a"; n="$(basename "$a" .c)";; *) f="$S/c/$a.c"; n="$a";; esac
          NAME="c_$n"; bash "$S/build_c.sh" "$f" >/dev/null
          TOP=tb_soc; TB="$T/tb_soc.sv"
          ARGS=("+hex=$S/build/$n.imem.hex" "+dhex=$S/build/$n.dmem.hex" "+dmem_fill=a5a5a5a5");;
  tb:*)   a="${WHAT#tb:}"; case "$a" in */*|*.sv) TB="$a"; NAME="$(basename "$a" .sv)";; *) TB="$T/$a.sv";; esac
          [ -f "$TB" ] || { echo "no testbench $TB"; exit 1; }
          TOP="$(sed -n 's/^[[:space:]]*module[[:space:]]\+\([A-Za-z_0-9]*\).*/\1/p' "$TB" | head -1)"; ARGS=();;
  *) echo "unknown run '$WHAT' (see the top of this file)"; exit 1;;
esac
verilator --binary --timing $TRACE +define+DUMP -Wno-fatal -Wno-lint -Wno-style \
  --top-module "$TOP" -Mdir "$WORK/obj" "$TB" "$RTLDIR"/*.sv > "$WORK/build.log" 2>&1 \
  || { echo "build failed:"; tail -n 20 "$WORK/build.log"; exit 1; }
( cd "$WORK" && "$WORK/obj/V$TOP" "${ARGS[@]}" "${EXTRA[@]}" | grep -a -E "RESULT|FAIL" || true )
DUMPED="$(ls "$WORK"/*.vcd 2>/dev/null | head -1)"
[ -n "$DUMPED" ] || { echo "this testbench wrote no waveform (does it have a DUMP block?)"; exit 1; }
mv "$DUMPED" "$OUT/$NAME.$FMT"
echo "waveform: $OUT/$NAME.$FMT ($(du -h "$OUT/$NAME.$FMT" | cut -f1))"
