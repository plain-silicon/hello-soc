# Chapter 4 test: data hazards and control hazards, each with a known answer.
#include "check.h"
.section .text.start
.globl _start
_start:
    # 1. Result needed by the very next instruction (EX/MEM forward)
    addi x1, x0, 5
    add  x2, x1, x1
    CHECK x2, 10, 2

    # 2. Needed two instructions later (MEM/WB forward)
    addi x1, x0, 3
    nop
    add  x2, x1, x1
    CHECK x2, 6, 3

    # 3. Needed three instructions later (register file write-through)
    addi x1, x0, 4
    nop
    nop
    add  x2, x1, x1
    CHECK x2, 8, 4

    # 4. Two older instructions write the same register: the newer one must win
    addi x1, x0, 1
    addi x1, x0, 2
    add  x2, x1, x1
    CHECK x2, 4, 5

    # 5. Both operands forwarded from different older instructions
    addi x1, x0, 7
    addi x2, x0, 9
    sub  x3, x2, x1
    CHECK x3, 2, 6

    # 6. A write to x0 must never be forwarded
    addi x0, x0, 7
    add  x1, x0, x0
    CHECK x1, 0, 7

    # 7. Load followed immediately by its user (load-use bubble)
    li   x10, 0x10000
    li   x11, 123
    sw   x11, 0(x10)
    lw   x3, 0(x10)
    add  x4, x3, x3
    CHECK x4, 246, 8

    # 8. Loaded value used as store data in the next instruction
    lw   x3, 0(x10)
    sw   x3, 4(x10)
    lw   x5, 4(x10)
    CHECK x5, 123, 9

    # 9. Taken branch: the two instructions behind it must not take effect
    li   x6, 0
    li   x7, 0
    beq  x0, x0, 1f
    addi x6, x0, 99
    addi x7, x0, 98
1:  CHECK x6, 0, 10
    CHECK x7, 0, 11

    # 10. Not-taken branch: the next instruction must run
    li   x6, 0
    bne  x0, x0, 2f
    addi x6, x0, 5
2:  CHECK x6, 5, 12

    # 11. jal to the next instruction: link = PC+4 = the target, usable at once
    jal  x5, 3f
3:  add  x6, x5, x5
    auipc x7, 0                  # address of this auipc = target + 4
    addi x8, x5, 4
    CHECKR x7, x8, 13
    add  x9, x5, x5
    CHECKR x6, x9, 14

    # 12. jalr through a register written by the instruction before it
    li   x6, 0
    li   x7, 0
    auipc x1, 0
    addi x1, x1, 20
    jalr x0, 0(x1)
    addi x6, x0, 99
    addi x7, x0, 98
    CHECK x6, 0, 15
    CHECK x7, 0, 16

    # 13. Many calls and returns: the link register must be right every time
    li   x12, 0
    li   x13, 24
4:  li   x1, 0
    jal  x1, fn
    addi x12, x12, 1
    blt  x12, x13, 4b
    CHECK x12, 24, 17
    j    test_pass
fn: jalr x0, 0(x1)
    PASS_FAIL_TAIL
