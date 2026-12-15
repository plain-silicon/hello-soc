# Chapter 5 test: byte, halfword and word loads and stores, every byte lane.
#include "check.h"
.section .text.start
.globl _start
_start:
    li   x10, 0x10000            # data SRAM base
    li   x1,  0x8899AABB
    sw   x1,  0(x10)

    # word load
    lw   x2, 0(x10)
    CHECK x2, 0x8899AABB, 2

    # zero-extended byte loads, one per lane
    lbu  x3, 0(x10)
    CHECK x3, 0xBB, 3
    lbu  x3, 1(x10)
    CHECK x3, 0xAA, 4
    lbu  x3, 2(x10)
    CHECK x3, 0x99, 5
    lbu  x3, 3(x10)
    CHECK x3, 0x88, 6

    # sign-extended byte loads (top bit set, then clear)
    lb   x3, 0(x10)
    CHECK x3, 0xFFFFFFBB, 7
    lb   x3, 3(x10)
    CHECK x3, 0xFFFFFF88, 8
    li   x1, 0x7F01FF80
    sw   x1, 4(x10)
    lb   x3, 7(x10)              # 0x7F: positive, stays positive
    CHECK x3, 0x7F, 9
    lb   x3, 6(x10)              # 0x01
    CHECK x3, 0x01, 10
    lb   x3, 5(x10)              # 0xFF -> -1
    CHECK x3, 0xFFFFFFFF, 11

    # halfword loads: both halves, signed and unsigned
    lhu  x3, 0(x10)
    CHECK x3, 0xAABB, 12
    lhu  x3, 2(x10)
    CHECK x3, 0x8899, 13
    lh   x3, 0(x10)
    CHECK x3, 0xFFFFAABB, 14
    lh   x3, 2(x10)
    CHECK x3, 0xFFFF8899, 15
    lh   x3, 6(x10)              # 0x7F01: positive
    CHECK x3, 0x7F01, 16

    # byte stores into each lane of a word of all ones: only that byte changes
    li   x1, -1
    sw   x1, 8(x10)
    li   x4, 0x12
    sb   x4, 8(x10)
    lw   x2, 8(x10)
    CHECK x2, 0xFFFFFF12, 17
    sw   x1, 8(x10)
    sb   x4, 9(x10)
    lw   x2, 8(x10)
    CHECK x2, 0xFFFF12FF, 18
    sw   x1, 8(x10)
    sb   x4, 10(x10)
    lw   x2, 8(x10)
    CHECK x2, 0xFF12FFFF, 19
    sw   x1, 8(x10)
    sb   x4, 11(x10)
    lw   x2, 8(x10)
    CHECK x2, 0x12FFFFFF, 20

    # halfword stores into each half; the other half is untouched
    li   x4, 0xBEEF
    sw   x1, 12(x10)
    sh   x4, 12(x10)
    lw   x2, 12(x10)
    CHECK x2, 0xFFFFBEEF, 21
    sw   x1, 12(x10)
    sh   x4, 14(x10)
    lw   x2, 12(x10)
    CHECK x2, 0xBEEFFFFF, 22

    # a store of a value with junk in the upper bits stores only the low part
    li   x4, 0xDEADBE77
    sw   x0, 16(x10)
    sb   x4, 17(x10)
    lw   x2, 16(x10)
    CHECK x2, 0x00007700, 23

    j    test_pass
    PASS_FAIL_TAIL
