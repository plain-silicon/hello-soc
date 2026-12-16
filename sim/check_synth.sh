#!/usr/bin/env bash
# check_synth.sh: elaborate the whole SoC with a synthesis front end (Yosys with the slang
# SystemVerilog reader). Simulation and lint accept some code that synthesis refuses, for
# example an asynchronous-reset branch that tests anything besides the reset. This check
# catches that class of mistake.
#   bash sim/check_synth.sh        prints PASS or FAIL; exit 1 on FAIL
# Needs yosys with the slang plugin, or yowasp-yosys (pip install yowasp-yosys), which has it built in.
# Without either it prints SKIP and exits 0.
set -u
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; RTL="$HERE/../rtl"
if command -v yowasp-yosys >/dev/null; then Y=yowasp-yosys
elif command -v yosys >/dev/null && yosys -p "plugin -i slang" >/dev/null 2>&1; then Y="yosys -m slang"
else echo "SKIP synth: no yosys with slang (pip install yowasp-yosys)"; exit 0; fi
LOG="$(mktemp)"; trap 'rm -f "$LOG"' EXIT
if (cd "$RTL" && $Y -q -p "read_slang --threads 1 $(ls *.sv | tr '\n' ' ') --top soc_top; hierarchy -check -top soc_top; proc; check -assert" > "$LOG" 2>&1); then
  echo "PASS synth (soc_top elaborates)"
else
  grep -i "error" "$LOG" | head -5; echo "FAIL synth"; exit 1
fi
