#include "check.h"
.section .text.start
.globl _start
_start:
    li x10, 0x10000
    sw x0, 0(x10)
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    lw x3, 0(x10)
    add x4, x3, x3
    j test_pass
    PASS_FAIL_TAIL
