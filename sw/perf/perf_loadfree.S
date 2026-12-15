#include "check.h"
.section .text.start
.globl _start
_start:
    li x10, 0x10000
    sw x0, 0(x10)
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    lw x3, 0(x10)
    addi x5, x0, 1
    j test_pass
    PASS_FAIL_TAIL
