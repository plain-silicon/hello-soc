#include "check.h"
.section .text.start
.globl _start
_start:
    li x10, 0x10000
    sw x0, 0(x10)
    li x1, 0
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    bne x0, x0, 1f
1:  addi x1, x1, 1
    j test_pass
    PASS_FAIL_TAIL
