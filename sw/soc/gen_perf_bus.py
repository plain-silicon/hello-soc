#!/usr/bin/env python3
"""Regenerate the five perf_bus_*.S cycle-count tests in this folder. Each test makes 100 accesses."""
import os, sys
N = 100
HDR = ('#include "check.h"\n.section .text.start\n.globl _start\n_start:\n'
       '    li x10, 0x10000\n    li x11, 0x10002000\n')
CMP = "# Compare the cycle count with perf_bus_nop to get the cost per access.\n"
TAIL = "    j test_pass\n    PASS_FAIL_TAIL\n"
REGS = ["x3", "x4", "x5", "x6", "x7", "x8"]
files = {
  "nop":    ("# Cycle-count test: 100 nops: the baseline, no bus access at all.\n",
             "", "".join("    nop\n" for i in range(N))),
  "sramld": ("# Cycle-count test: 100 loads from the data SRAM through the AHB-Lite bus.\n",
             "", "".join("    lw %s, 0(x10)\n" % REGS[i % 6] for i in range(N))),
  "sramst": ("# Cycle-count test: 100 stores to the data SRAM through the AHB-Lite bus.\n",
             "    li x3, 7\n", "".join("    sw x3, 0(x10)\n" for i in range(N))),
  "apbld":  ("# Cycle-count test: 100 loads from the GPIO DATA register (an APB peripheral, read through the bridge).\n",
             "", "".join("    lw %s, 4(x11)\n" % REGS[i % 6] for i in range(N))),
  "apbst":  ("# Cycle-count test: 100 stores to the GPIO DATA register (an APB peripheral, written through the bridge).\n",
             "    li x3, 7\n", "".join("    sw x3, 4(x11)\n" for i in range(N))),
}
out = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.abspath(__file__))
for k, (title, pre, body) in files.items():
    open(os.path.join(out, "perf_bus_%s.S" % k), "w").write(title + CMP + HDR + pre + body + TAIL)
