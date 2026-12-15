#!/usr/bin/env bash
# Run every self-checking testbench in tb/ with Verilator.
# Each testbench prints one line "RESULT: PASS" or "RESULT: FAIL".
# Usage: bash sim/run_tests.sh [name-filter]
# HELLOSOC_SKIP_SW=1 reuses the already built programs in sw/build (used by mutants.py).
# HELLOSOC_VFLAGS / HELLOSOC_COVDIR add Verilator flags and collect coverage files (sim/coverage.sh).
set -u
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"
. "$ROOT/tools/env.sh"
RTLDIR="${HELLOSOC_RTL:-$HERE/../rtl}"      # HELLOSOC_RTL=<dir> runs the tests on a modified copy of the RTL
RTL=("$RTLDIR"/*.sv)
BUILD="${HELLOSOC_BUILD:-$HERE/build}"
FILTER="${1:-}"
pass=0; fail=0

run_one() {   # name  top  tbfile  [plusarg...]
  local name="$1" top="$2" tb="$3"; shift 3
  local out="$BUILD/$top"           # one compiled simulator per testbench, shared by its tests
  if [ ! -x "$out/V$top" ] || [ -n "$(find "$RTLDIR" "$tb" -name '*.sv' -newer "$out/V$top" -print -quit)" ]; then
    rm -rf "$out"
    verilator --binary --timing -Wno-fatal -Wno-lint -Wno-style \
      ${HELLOSOC_VFLAGS:-} --top-module "$top" -Mdir "$out" "$tb" "${RTL[@]}" >"$BUILD/$top.build.log" 2>&1 \
      || { echo "BUILD FAIL  $name (see $BUILD/$top.build.log)"; fail=$((fail+1)); return; }
  fi
  local cov=""
  if [ -n "${HELLOSOC_COVDIR:-}" ]; then covn=$((${covn:-0}+1)); cov="+verilator+coverage+file+$HELLOSOC_COVDIR/$top.$covn.dat"; fi
  local res; res="$("$out/V$top" "$@" $cov 2>&1 | grep -a -E "RESULT:|FAIL")"
  if echo "$res" | grep -a -q "RESULT: PASS" && ! echo "$res" | grep -a -q "FAIL"; then
    echo "PASS        $name $*"; pass=$((pass+1))
  else
    echo "FAIL        $name $*"; echo "$res" | sed 's/^/            /'; fail=$((fail+1))
  fi
}

mkdir -p "$BUILD"
want() { [ -z "$FILTER" ] || [[ "$1" == *"$FILTER"* ]]; }

T="$HERE/../tb"
want core_regression   && run_one core_regression   rv32i_core_tb       "$T/rv32i_core_tb.sv"
want imm_alu           && run_one imm_alu           tb_imm_alu      "$T/tb_imm_alu.sv"
want auipc             && run_one auipc             tb_auipc        "$T/tb_auipc.sv"
if want jal_stall; then
  for n in -1 1 2 3 4 5 6 7; do run_one jal_stall tb_jal_stall "$T/tb_jal_stall.sv" +stall_at=$n; done
fi
want decode            && run_one decode            tb_decode_sweep     "$T/tb_decode_sweep.sv"
want bridge            && run_one bridge            tb_bridge           "$T/tb_bridge.sv"
want ch3_pipeline      && run_one ch3_pipeline      tb_ch3_pipeline     "$T/tb_ch3_pipeline.sv"

# Assembly programs on the bare core: once clean, then with random pipeline freezes.
asm_test() {   # name
  local n="$1"
  [ -n "${HELLOSOC_SKIP_SW:-}" ] || bash "$HERE/../sw/build_asm.sh" "$HERE/../sw/asm/$n.S" || { echo "ASM FAIL    $n"; fail=$((fail+1)); return; }
  local hex="$HERE/../sw/build/$n.hex"
  run_one "asm_$n" tb_core_asm "$T/tb_core_asm.sv" +hex="$hex"
  for seed in 1 2 3; do run_one "asm_$n" tb_core_asm "$T/tb_core_asm.sv" +hex="$hex" +stall_pct=30 +seed=$seed; done
}
for f in "$HERE"/../sw/asm/*.S; do n="$(basename "$f" .S)"; want "$n" && asm_test "$n"; done

# C programs (sw/c/*.c) on the full SoC. Data SRAM starts full of junk, like real memory.
c_test() {   # name  [extra plusargs]
  local n="$1"; shift
  [ -n "${HELLOSOC_SKIP_SW:-}" ] || bash "$HERE/../sw/build_c.sh" "$HERE/../sw/c/$n.c" >/dev/null || { echo "C FAIL      $n"; fail=$((fail+1)); return; }
  run_one "c_$n" tb_soc "$T/tb_soc.sv" +hex="$HERE/../sw/build/$n.imem.hex" +dhex="$HERE/../sw/build/$n.dmem.hex" +dmem_fill=a5a5a5a5 "$@"
}
want hello && c_test hello '+expect_uart=hello, world
'
want ctest && c_test ctest '+expect_uart=ctest: fib(12)=144 x*y=7006652 nocilis 12345 ok
'

# Whole-SoC programs (sw/soc/*.S), linked for the real memory map.
soc_test() {   # name  [extra plusargs]
  local n="$1"; shift
  [ -n "${HELLOSOC_SKIP_SW:-}" ] || LD=link_soc.ld bash "$HERE/../sw/build_asm.sh" "$HERE/../sw/soc/$n.S" || { echo "ASM FAIL    $n"; fail=$((fail+1)); return; }
  run_one "soc_$n" tb_soc "$T/tb_soc.sv" +hex="$HERE/../sw/build/$n.hex" "$@"
}
want soc_mmio && soc_test soc_mmio +gpio_ext=c0 '+expect_uart=OK
'

want soc_uart && soc_test soc_uart +loopback
want soc_gpio && soc_test soc_gpio +gpio_ext=0a +expect_gpio=96
want soc_uart_drop && soc_test soc_uart_drop '+expect_uart=AC'
want soc_uart_rx && soc_test soc_uart_rx +inject=6b

# Structural checks: lint and the clock-domain discipline.
check_lint() {
  local out
  out="$(verilator --lint-only -Wall -Wno-DECLFILENAME -Wno-UNUSEDSIGNAL -Wno-UNUSEDPARAM \
         --top-module soc_top "${RTL[@]}" 2>&1)"
  if [ -z "$(echo "$out" | grep -E '^%(Warning|Error)')" ]; then echo "PASS        lint"; pass=$((pass+1))
  else echo "FAIL        lint"; echo "$out" | grep -E '^%(Warning|Error)' | head -5 | sed 's/^/            /'; fail=$((fail+1)); fi
}
check_sync() {
  if HELLOSOC_RTL="$RTLDIR" "${PYTHON:-python3}" "$HERE/check_sync.py" >/dev/null 2>&1; then echo "PASS        sync_discipline"; pass=$((pass+1))
  else echo "FAIL        sync_discipline"; fail=$((fail+1)); fi
}
want lint && check_lint
want sync && check_sync

echo "----"; echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
