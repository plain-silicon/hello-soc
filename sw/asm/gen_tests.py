#!/usr/bin/env python3
"""Regenerate the two long, repetitive self-checking tests:
     branches.S  every conditional branch against boundary operands
     isa_alu.S   every ALU operation (register and immediate forms) against boundary operands
The expected values are computed here from the RV32I definition, not from the RTL.

branches.S has 4208 lines and checks 2..601; isa_alu.S has 2667 lines and checks 2..748.
Usage: python3 sw/asm/gen_tests.py [outdir]     (default: the folder of this script)"""
import os, sys

M = 0xFFFFFFFF
def s32(v): v &= M; return v - (1 << 32) if v & 0x80000000 else v
def ins(op, args): return "    %s %s" % (op.ljust(4), args)

# ---------------------------------------------------------------- branches.S
BR_VALS = [0x0, 0x1, 0x2, 0xffffffff, 0xfffffffe, 0x7fffffff, 0x80000000, 0x40000000, 0xc0000000, 0x12345678]
BR_OPS = [("beq",  lambda a, b: a == b),
          ("bne",  lambda a, b: a != b),
          ("blt",  lambda a, b: s32(a) < s32(b)),
          ("bge",  lambda a, b: s32(a) >= s32(b)),
          ("bltu", lambda a, b: a < b),
          ("bgeu", lambda a, b: a >= b)]

def branches():
    L = ["# Every conditional branch against boundary operands. Expected outcomes were",
         "# computed from the RISC-V definition (signed vs unsigned compare), not from the RTL.",
         '#include "check.h"', ".section .text.start", ".globl _start", "_start:"]
    n = 2
    for op, f in BR_OPS:
        for a in BR_VALS:
            for b in BR_VALS:
                L += [ins("li", "x1, 0x%x" % a), ins("li", "x2, 0x%x" % b), ins("li", "x3, 0"),
                      ins(op, "x1, x2, 1f"), ins("j", "2f"),
                      "1:  li   x3, 1", "2:  CHECK x3, %d, %d" % (1 if f(a, b) else 0, n)]
                n += 1
    L += [ins("j", "test_pass"), "    PASS_FAIL_TAIL"]
    return L

# ---------------------------------------------------------------- isa_alu.S
A_VALS = [0x0, 0x1, 0xffffffff, 0x7fffffff, 0x80000000, 0x12345678]        # rs1
B_VALS = [0x0, 0x1, 0x1f, 0x20, 0xffffffff, 0x80000000, 0x7fffffff]         # rs2 (incl. shift amounts 31, 32)
IMMS   = [0, 1, -1, 2047, -2048, 1024, -8]
SHAMTS = [0, 1, 5, 31]
R_OPS = [("add",  lambda a, b: a + b),
         ("sub",  lambda a, b: a - b),
         ("and",  lambda a, b: a & b),
         ("or",   lambda a, b: a | b),
         ("xor",  lambda a, b: a ^ b),
         ("sll",  lambda a, b: a << (b & 31)),
         ("srl",  lambda a, b: a >> (b & 31)),
         ("sra",  lambda a, b: s32(a) >> (b & 31)),
         ("slt",  lambda a, b: int(s32(a) < s32(b))),
         ("sltu", lambda a, b: int(a < b))]
I_OPS = [("addi", lambda a, i: a + i),
         ("andi", lambda a, i: a & (i & M)),
         ("ori",  lambda a, i: a | (i & M)),
         ("xori", lambda a, i: a ^ (i & M)),
         ("slti", lambda a, i: int(s32(a) < i)),
         ("sltiu", lambda a, i: int(a < (i & M)))]
SH_OPS = [("slli", lambda a, s: a << s),
          ("srli", lambda a, s: a >> s),
          ("srai", lambda a, s: s32(a) >> s)]

def isa_alu():
    L = ["# ALU operations against boundary operands (wrap-around, signed vs unsigned,",
         "# shift amounts including 32 and above). Expected values are computed from the",
         "# RISC-V definition, not from the RTL.",
         '#include "check.h"', ".section .text.start", ".globl _start", "_start:"]
    n = 2
    def chk(v):
        nonlocal n
        L.append("    CHECK x3, 0x%x, %d" % (v & M, n)); n += 1
    for op, f in R_OPS:
        for a in A_VALS:
            for b in B_VALS:
                L += [ins("li", "x1, 0x%x" % a), ins("li", "x2, 0x%x" % b), ins(op, "x3, x1, x2")]
                chk(f(a, b))
    for op, f in I_OPS:
        for a in A_VALS:
            for i in IMMS:
                L += [ins("li", "x1, 0x%x" % a), ins(op, "x3, x1, %d" % i)]
                chk(f(a, i))
    for op, f in SH_OPS:
        for a in A_VALS:
            for s in SHAMTS:
                L += [ins("li", "x1, 0x%x" % a), ins(op, "x3, x1, %d" % s)]
                chk(f(a, s))
    for u in (0x80000, 0x12345):
        L.append(ins("lui", "x3, 0x%x" % u)); chk(u << 12)
    L.append(ins("addi", "x0, x0, 5"))
    L.append("    CHECK x0, 0, %d" % n)
    L += [ins("j", "test_pass"), "    PASS_FAIL_TAIL"]
    return L

if __name__ == "__main__":
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.abspath(__file__))
    for name, fn in (("branches.S", branches), ("isa_alu.S", isa_alu)):
        L = fn()
        open(os.path.join(out, name), "w").write("\n".join(L) + "\n")
        print("%s: %d lines" % (name, len(L)))
