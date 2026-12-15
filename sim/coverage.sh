#!/usr/bin/env bash
# Line and toggle coverage of the design over the whole regression (Verilator).
#   bash sim/coverage.sh      ->  sim/coverage/summary.txt and annotated sources in sim/coverage/annotated/
set -e
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$HERE/../tools/env.sh" 2>/dev/null || true
OUT="$HERE/coverage"; rm -rf "$OUT"; mkdir -p "$OUT/dat"
HELLOSOC_SKIP_SW=1 HELLOSOC_BUILD="$OUT/build" HELLOSOC_VFLAGS="--coverage-line --coverage-toggle" \
  HELLOSOC_COVDIR="$OUT/dat" bash "$HERE/run_tests.sh" > "$OUT/regression.log" 2>&1 || true
tail -1 "$OUT/regression.log"
verilator_coverage --annotate "$OUT/annotated" --annotate-min 1 "$OUT"/dat/*.dat > "$OUT/summary.txt" 2>&1
verilator_coverage --write-info "$OUT/merged.info" "$OUT"/dat/*.dat >/dev/null 2>&1 || true
cat "$OUT/summary.txt" | tail -5
