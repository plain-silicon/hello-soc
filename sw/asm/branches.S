# Every conditional branch against boundary operands. Expected outcomes were
# computed from the RISC-V definition (signed vs unsigned compare), not from the RTL.
#include "check.h"
.section .text.start
.globl _start
_start:
    li   x1, 0x0
    li   x2, 0x0
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 2
    li   x1, 0x0
    li   x2, 0x1
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 3
    li   x1, 0x0
    li   x2, 0x2
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 4
    li   x1, 0x0
    li   x2, 0xffffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 5
    li   x1, 0x0
    li   x2, 0xfffffffe
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 6
    li   x1, 0x0
    li   x2, 0x7fffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 7
    li   x1, 0x0
    li   x2, 0x80000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 8
    li   x1, 0x0
    li   x2, 0x40000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 9
    li   x1, 0x0
    li   x2, 0xc0000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 10
    li   x1, 0x0
    li   x2, 0x12345678
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 11
    li   x1, 0x1
    li   x2, 0x0
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 12
    li   x1, 0x1
    li   x2, 0x1
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 13
    li   x1, 0x1
    li   x2, 0x2
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 14
    li   x1, 0x1
    li   x2, 0xffffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 15
    li   x1, 0x1
    li   x2, 0xfffffffe
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 16
    li   x1, 0x1
    li   x2, 0x7fffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 17
    li   x1, 0x1
    li   x2, 0x80000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 18
    li   x1, 0x1
    li   x2, 0x40000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 19
    li   x1, 0x1
    li   x2, 0xc0000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 20
    li   x1, 0x1
    li   x2, 0x12345678
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 21
    li   x1, 0x2
    li   x2, 0x0
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 22
    li   x1, 0x2
    li   x2, 0x1
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 23
    li   x1, 0x2
    li   x2, 0x2
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 24
    li   x1, 0x2
    li   x2, 0xffffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 25
    li   x1, 0x2
    li   x2, 0xfffffffe
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 26
    li   x1, 0x2
    li   x2, 0x7fffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 27
    li   x1, 0x2
    li   x2, 0x80000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 28
    li   x1, 0x2
    li   x2, 0x40000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 29
    li   x1, 0x2
    li   x2, 0xc0000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 30
    li   x1, 0x2
    li   x2, 0x12345678
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 31
    li   x1, 0xffffffff
    li   x2, 0x0
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 32
    li   x1, 0xffffffff
    li   x2, 0x1
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 33
    li   x1, 0xffffffff
    li   x2, 0x2
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 34
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 35
    li   x1, 0xffffffff
    li   x2, 0xfffffffe
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 36
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 37
    li   x1, 0xffffffff
    li   x2, 0x80000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 38
    li   x1, 0xffffffff
    li   x2, 0x40000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 39
    li   x1, 0xffffffff
    li   x2, 0xc0000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 40
    li   x1, 0xffffffff
    li   x2, 0x12345678
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 41
    li   x1, 0xfffffffe
    li   x2, 0x0
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 42
    li   x1, 0xfffffffe
    li   x2, 0x1
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 43
    li   x1, 0xfffffffe
    li   x2, 0x2
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 44
    li   x1, 0xfffffffe
    li   x2, 0xffffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 45
    li   x1, 0xfffffffe
    li   x2, 0xfffffffe
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 46
    li   x1, 0xfffffffe
    li   x2, 0x7fffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 47
    li   x1, 0xfffffffe
    li   x2, 0x80000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 48
    li   x1, 0xfffffffe
    li   x2, 0x40000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 49
    li   x1, 0xfffffffe
    li   x2, 0xc0000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 50
    li   x1, 0xfffffffe
    li   x2, 0x12345678
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 51
    li   x1, 0x7fffffff
    li   x2, 0x0
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 52
    li   x1, 0x7fffffff
    li   x2, 0x1
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 53
    li   x1, 0x7fffffff
    li   x2, 0x2
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 54
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 55
    li   x1, 0x7fffffff
    li   x2, 0xfffffffe
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 56
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 57
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 58
    li   x1, 0x7fffffff
    li   x2, 0x40000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 59
    li   x1, 0x7fffffff
    li   x2, 0xc0000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 60
    li   x1, 0x7fffffff
    li   x2, 0x12345678
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 61
    li   x1, 0x80000000
    li   x2, 0x0
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 62
    li   x1, 0x80000000
    li   x2, 0x1
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 63
    li   x1, 0x80000000
    li   x2, 0x2
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 64
    li   x1, 0x80000000
    li   x2, 0xffffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 65
    li   x1, 0x80000000
    li   x2, 0xfffffffe
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 66
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 67
    li   x1, 0x80000000
    li   x2, 0x80000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 68
    li   x1, 0x80000000
    li   x2, 0x40000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 69
    li   x1, 0x80000000
    li   x2, 0xc0000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 70
    li   x1, 0x80000000
    li   x2, 0x12345678
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 71
    li   x1, 0x40000000
    li   x2, 0x0
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 72
    li   x1, 0x40000000
    li   x2, 0x1
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 73
    li   x1, 0x40000000
    li   x2, 0x2
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 74
    li   x1, 0x40000000
    li   x2, 0xffffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 75
    li   x1, 0x40000000
    li   x2, 0xfffffffe
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 76
    li   x1, 0x40000000
    li   x2, 0x7fffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 77
    li   x1, 0x40000000
    li   x2, 0x80000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 78
    li   x1, 0x40000000
    li   x2, 0x40000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 79
    li   x1, 0x40000000
    li   x2, 0xc0000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 80
    li   x1, 0x40000000
    li   x2, 0x12345678
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 81
    li   x1, 0xc0000000
    li   x2, 0x0
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 82
    li   x1, 0xc0000000
    li   x2, 0x1
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 83
    li   x1, 0xc0000000
    li   x2, 0x2
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 84
    li   x1, 0xc0000000
    li   x2, 0xffffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 85
    li   x1, 0xc0000000
    li   x2, 0xfffffffe
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 86
    li   x1, 0xc0000000
    li   x2, 0x7fffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 87
    li   x1, 0xc0000000
    li   x2, 0x80000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 88
    li   x1, 0xc0000000
    li   x2, 0x40000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 89
    li   x1, 0xc0000000
    li   x2, 0xc0000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 90
    li   x1, 0xc0000000
    li   x2, 0x12345678
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 91
    li   x1, 0x12345678
    li   x2, 0x0
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 92
    li   x1, 0x12345678
    li   x2, 0x1
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 93
    li   x1, 0x12345678
    li   x2, 0x2
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 94
    li   x1, 0x12345678
    li   x2, 0xffffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 95
    li   x1, 0x12345678
    li   x2, 0xfffffffe
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 96
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 97
    li   x1, 0x12345678
    li   x2, 0x80000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 98
    li   x1, 0x12345678
    li   x2, 0x40000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 99
    li   x1, 0x12345678
    li   x2, 0xc0000000
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 100
    li   x1, 0x12345678
    li   x2, 0x12345678
    li   x3, 0
    beq  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 101
    li   x1, 0x0
    li   x2, 0x0
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 102
    li   x1, 0x0
    li   x2, 0x1
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 103
    li   x1, 0x0
    li   x2, 0x2
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 104
    li   x1, 0x0
    li   x2, 0xffffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 105
    li   x1, 0x0
    li   x2, 0xfffffffe
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 106
    li   x1, 0x0
    li   x2, 0x7fffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 107
    li   x1, 0x0
    li   x2, 0x80000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 108
    li   x1, 0x0
    li   x2, 0x40000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 109
    li   x1, 0x0
    li   x2, 0xc0000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 110
    li   x1, 0x0
    li   x2, 0x12345678
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 111
    li   x1, 0x1
    li   x2, 0x0
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 112
    li   x1, 0x1
    li   x2, 0x1
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 113
    li   x1, 0x1
    li   x2, 0x2
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 114
    li   x1, 0x1
    li   x2, 0xffffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 115
    li   x1, 0x1
    li   x2, 0xfffffffe
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 116
    li   x1, 0x1
    li   x2, 0x7fffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 117
    li   x1, 0x1
    li   x2, 0x80000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 118
    li   x1, 0x1
    li   x2, 0x40000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 119
    li   x1, 0x1
    li   x2, 0xc0000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 120
    li   x1, 0x1
    li   x2, 0x12345678
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 121
    li   x1, 0x2
    li   x2, 0x0
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 122
    li   x1, 0x2
    li   x2, 0x1
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 123
    li   x1, 0x2
    li   x2, 0x2
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 124
    li   x1, 0x2
    li   x2, 0xffffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 125
    li   x1, 0x2
    li   x2, 0xfffffffe
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 126
    li   x1, 0x2
    li   x2, 0x7fffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 127
    li   x1, 0x2
    li   x2, 0x80000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 128
    li   x1, 0x2
    li   x2, 0x40000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 129
    li   x1, 0x2
    li   x2, 0xc0000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 130
    li   x1, 0x2
    li   x2, 0x12345678
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 131
    li   x1, 0xffffffff
    li   x2, 0x0
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 132
    li   x1, 0xffffffff
    li   x2, 0x1
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 133
    li   x1, 0xffffffff
    li   x2, 0x2
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 134
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 135
    li   x1, 0xffffffff
    li   x2, 0xfffffffe
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 136
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 137
    li   x1, 0xffffffff
    li   x2, 0x80000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 138
    li   x1, 0xffffffff
    li   x2, 0x40000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 139
    li   x1, 0xffffffff
    li   x2, 0xc0000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 140
    li   x1, 0xffffffff
    li   x2, 0x12345678
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 141
    li   x1, 0xfffffffe
    li   x2, 0x0
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 142
    li   x1, 0xfffffffe
    li   x2, 0x1
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 143
    li   x1, 0xfffffffe
    li   x2, 0x2
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 144
    li   x1, 0xfffffffe
    li   x2, 0xffffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 145
    li   x1, 0xfffffffe
    li   x2, 0xfffffffe
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 146
    li   x1, 0xfffffffe
    li   x2, 0x7fffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 147
    li   x1, 0xfffffffe
    li   x2, 0x80000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 148
    li   x1, 0xfffffffe
    li   x2, 0x40000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 149
    li   x1, 0xfffffffe
    li   x2, 0xc0000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 150
    li   x1, 0xfffffffe
    li   x2, 0x12345678
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 151
    li   x1, 0x7fffffff
    li   x2, 0x0
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 152
    li   x1, 0x7fffffff
    li   x2, 0x1
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 153
    li   x1, 0x7fffffff
    li   x2, 0x2
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 154
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 155
    li   x1, 0x7fffffff
    li   x2, 0xfffffffe
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 156
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 157
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 158
    li   x1, 0x7fffffff
    li   x2, 0x40000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 159
    li   x1, 0x7fffffff
    li   x2, 0xc0000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 160
    li   x1, 0x7fffffff
    li   x2, 0x12345678
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 161
    li   x1, 0x80000000
    li   x2, 0x0
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 162
    li   x1, 0x80000000
    li   x2, 0x1
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 163
    li   x1, 0x80000000
    li   x2, 0x2
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 164
    li   x1, 0x80000000
    li   x2, 0xffffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 165
    li   x1, 0x80000000
    li   x2, 0xfffffffe
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 166
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 167
    li   x1, 0x80000000
    li   x2, 0x80000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 168
    li   x1, 0x80000000
    li   x2, 0x40000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 169
    li   x1, 0x80000000
    li   x2, 0xc0000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 170
    li   x1, 0x80000000
    li   x2, 0x12345678
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 171
    li   x1, 0x40000000
    li   x2, 0x0
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 172
    li   x1, 0x40000000
    li   x2, 0x1
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 173
    li   x1, 0x40000000
    li   x2, 0x2
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 174
    li   x1, 0x40000000
    li   x2, 0xffffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 175
    li   x1, 0x40000000
    li   x2, 0xfffffffe
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 176
    li   x1, 0x40000000
    li   x2, 0x7fffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 177
    li   x1, 0x40000000
    li   x2, 0x80000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 178
    li   x1, 0x40000000
    li   x2, 0x40000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 179
    li   x1, 0x40000000
    li   x2, 0xc0000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 180
    li   x1, 0x40000000
    li   x2, 0x12345678
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 181
    li   x1, 0xc0000000
    li   x2, 0x0
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 182
    li   x1, 0xc0000000
    li   x2, 0x1
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 183
    li   x1, 0xc0000000
    li   x2, 0x2
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 184
    li   x1, 0xc0000000
    li   x2, 0xffffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 185
    li   x1, 0xc0000000
    li   x2, 0xfffffffe
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 186
    li   x1, 0xc0000000
    li   x2, 0x7fffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 187
    li   x1, 0xc0000000
    li   x2, 0x80000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 188
    li   x1, 0xc0000000
    li   x2, 0x40000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 189
    li   x1, 0xc0000000
    li   x2, 0xc0000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 190
    li   x1, 0xc0000000
    li   x2, 0x12345678
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 191
    li   x1, 0x12345678
    li   x2, 0x0
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 192
    li   x1, 0x12345678
    li   x2, 0x1
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 193
    li   x1, 0x12345678
    li   x2, 0x2
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 194
    li   x1, 0x12345678
    li   x2, 0xffffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 195
    li   x1, 0x12345678
    li   x2, 0xfffffffe
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 196
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 197
    li   x1, 0x12345678
    li   x2, 0x80000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 198
    li   x1, 0x12345678
    li   x2, 0x40000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 199
    li   x1, 0x12345678
    li   x2, 0xc0000000
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 200
    li   x1, 0x12345678
    li   x2, 0x12345678
    li   x3, 0
    bne  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 201
    li   x1, 0x0
    li   x2, 0x0
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 202
    li   x1, 0x0
    li   x2, 0x1
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 203
    li   x1, 0x0
    li   x2, 0x2
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 204
    li   x1, 0x0
    li   x2, 0xffffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 205
    li   x1, 0x0
    li   x2, 0xfffffffe
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 206
    li   x1, 0x0
    li   x2, 0x7fffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 207
    li   x1, 0x0
    li   x2, 0x80000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 208
    li   x1, 0x0
    li   x2, 0x40000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 209
    li   x1, 0x0
    li   x2, 0xc0000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 210
    li   x1, 0x0
    li   x2, 0x12345678
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 211
    li   x1, 0x1
    li   x2, 0x0
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 212
    li   x1, 0x1
    li   x2, 0x1
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 213
    li   x1, 0x1
    li   x2, 0x2
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 214
    li   x1, 0x1
    li   x2, 0xffffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 215
    li   x1, 0x1
    li   x2, 0xfffffffe
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 216
    li   x1, 0x1
    li   x2, 0x7fffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 217
    li   x1, 0x1
    li   x2, 0x80000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 218
    li   x1, 0x1
    li   x2, 0x40000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 219
    li   x1, 0x1
    li   x2, 0xc0000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 220
    li   x1, 0x1
    li   x2, 0x12345678
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 221
    li   x1, 0x2
    li   x2, 0x0
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 222
    li   x1, 0x2
    li   x2, 0x1
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 223
    li   x1, 0x2
    li   x2, 0x2
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 224
    li   x1, 0x2
    li   x2, 0xffffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 225
    li   x1, 0x2
    li   x2, 0xfffffffe
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 226
    li   x1, 0x2
    li   x2, 0x7fffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 227
    li   x1, 0x2
    li   x2, 0x80000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 228
    li   x1, 0x2
    li   x2, 0x40000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 229
    li   x1, 0x2
    li   x2, 0xc0000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 230
    li   x1, 0x2
    li   x2, 0x12345678
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 231
    li   x1, 0xffffffff
    li   x2, 0x0
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 232
    li   x1, 0xffffffff
    li   x2, 0x1
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 233
    li   x1, 0xffffffff
    li   x2, 0x2
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 234
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 235
    li   x1, 0xffffffff
    li   x2, 0xfffffffe
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 236
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 237
    li   x1, 0xffffffff
    li   x2, 0x80000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 238
    li   x1, 0xffffffff
    li   x2, 0x40000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 239
    li   x1, 0xffffffff
    li   x2, 0xc0000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 240
    li   x1, 0xffffffff
    li   x2, 0x12345678
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 241
    li   x1, 0xfffffffe
    li   x2, 0x0
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 242
    li   x1, 0xfffffffe
    li   x2, 0x1
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 243
    li   x1, 0xfffffffe
    li   x2, 0x2
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 244
    li   x1, 0xfffffffe
    li   x2, 0xffffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 245
    li   x1, 0xfffffffe
    li   x2, 0xfffffffe
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 246
    li   x1, 0xfffffffe
    li   x2, 0x7fffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 247
    li   x1, 0xfffffffe
    li   x2, 0x80000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 248
    li   x1, 0xfffffffe
    li   x2, 0x40000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 249
    li   x1, 0xfffffffe
    li   x2, 0xc0000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 250
    li   x1, 0xfffffffe
    li   x2, 0x12345678
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 251
    li   x1, 0x7fffffff
    li   x2, 0x0
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 252
    li   x1, 0x7fffffff
    li   x2, 0x1
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 253
    li   x1, 0x7fffffff
    li   x2, 0x2
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 254
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 255
    li   x1, 0x7fffffff
    li   x2, 0xfffffffe
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 256
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 257
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 258
    li   x1, 0x7fffffff
    li   x2, 0x40000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 259
    li   x1, 0x7fffffff
    li   x2, 0xc0000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 260
    li   x1, 0x7fffffff
    li   x2, 0x12345678
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 261
    li   x1, 0x80000000
    li   x2, 0x0
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 262
    li   x1, 0x80000000
    li   x2, 0x1
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 263
    li   x1, 0x80000000
    li   x2, 0x2
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 264
    li   x1, 0x80000000
    li   x2, 0xffffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 265
    li   x1, 0x80000000
    li   x2, 0xfffffffe
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 266
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 267
    li   x1, 0x80000000
    li   x2, 0x80000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 268
    li   x1, 0x80000000
    li   x2, 0x40000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 269
    li   x1, 0x80000000
    li   x2, 0xc0000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 270
    li   x1, 0x80000000
    li   x2, 0x12345678
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 271
    li   x1, 0x40000000
    li   x2, 0x0
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 272
    li   x1, 0x40000000
    li   x2, 0x1
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 273
    li   x1, 0x40000000
    li   x2, 0x2
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 274
    li   x1, 0x40000000
    li   x2, 0xffffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 275
    li   x1, 0x40000000
    li   x2, 0xfffffffe
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 276
    li   x1, 0x40000000
    li   x2, 0x7fffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 277
    li   x1, 0x40000000
    li   x2, 0x80000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 278
    li   x1, 0x40000000
    li   x2, 0x40000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 279
    li   x1, 0x40000000
    li   x2, 0xc0000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 280
    li   x1, 0x40000000
    li   x2, 0x12345678
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 281
    li   x1, 0xc0000000
    li   x2, 0x0
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 282
    li   x1, 0xc0000000
    li   x2, 0x1
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 283
    li   x1, 0xc0000000
    li   x2, 0x2
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 284
    li   x1, 0xc0000000
    li   x2, 0xffffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 285
    li   x1, 0xc0000000
    li   x2, 0xfffffffe
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 286
    li   x1, 0xc0000000
    li   x2, 0x7fffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 287
    li   x1, 0xc0000000
    li   x2, 0x80000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 288
    li   x1, 0xc0000000
    li   x2, 0x40000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 289
    li   x1, 0xc0000000
    li   x2, 0xc0000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 290
    li   x1, 0xc0000000
    li   x2, 0x12345678
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 291
    li   x1, 0x12345678
    li   x2, 0x0
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 292
    li   x1, 0x12345678
    li   x2, 0x1
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 293
    li   x1, 0x12345678
    li   x2, 0x2
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 294
    li   x1, 0x12345678
    li   x2, 0xffffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 295
    li   x1, 0x12345678
    li   x2, 0xfffffffe
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 296
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 297
    li   x1, 0x12345678
    li   x2, 0x80000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 298
    li   x1, 0x12345678
    li   x2, 0x40000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 299
    li   x1, 0x12345678
    li   x2, 0xc0000000
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 300
    li   x1, 0x12345678
    li   x2, 0x12345678
    li   x3, 0
    blt  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 301
    li   x1, 0x0
    li   x2, 0x0
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 302
    li   x1, 0x0
    li   x2, 0x1
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 303
    li   x1, 0x0
    li   x2, 0x2
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 304
    li   x1, 0x0
    li   x2, 0xffffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 305
    li   x1, 0x0
    li   x2, 0xfffffffe
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 306
    li   x1, 0x0
    li   x2, 0x7fffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 307
    li   x1, 0x0
    li   x2, 0x80000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 308
    li   x1, 0x0
    li   x2, 0x40000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 309
    li   x1, 0x0
    li   x2, 0xc0000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 310
    li   x1, 0x0
    li   x2, 0x12345678
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 311
    li   x1, 0x1
    li   x2, 0x0
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 312
    li   x1, 0x1
    li   x2, 0x1
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 313
    li   x1, 0x1
    li   x2, 0x2
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 314
    li   x1, 0x1
    li   x2, 0xffffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 315
    li   x1, 0x1
    li   x2, 0xfffffffe
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 316
    li   x1, 0x1
    li   x2, 0x7fffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 317
    li   x1, 0x1
    li   x2, 0x80000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 318
    li   x1, 0x1
    li   x2, 0x40000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 319
    li   x1, 0x1
    li   x2, 0xc0000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 320
    li   x1, 0x1
    li   x2, 0x12345678
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 321
    li   x1, 0x2
    li   x2, 0x0
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 322
    li   x1, 0x2
    li   x2, 0x1
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 323
    li   x1, 0x2
    li   x2, 0x2
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 324
    li   x1, 0x2
    li   x2, 0xffffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 325
    li   x1, 0x2
    li   x2, 0xfffffffe
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 326
    li   x1, 0x2
    li   x2, 0x7fffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 327
    li   x1, 0x2
    li   x2, 0x80000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 328
    li   x1, 0x2
    li   x2, 0x40000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 329
    li   x1, 0x2
    li   x2, 0xc0000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 330
    li   x1, 0x2
    li   x2, 0x12345678
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 331
    li   x1, 0xffffffff
    li   x2, 0x0
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 332
    li   x1, 0xffffffff
    li   x2, 0x1
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 333
    li   x1, 0xffffffff
    li   x2, 0x2
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 334
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 335
    li   x1, 0xffffffff
    li   x2, 0xfffffffe
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 336
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 337
    li   x1, 0xffffffff
    li   x2, 0x80000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 338
    li   x1, 0xffffffff
    li   x2, 0x40000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 339
    li   x1, 0xffffffff
    li   x2, 0xc0000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 340
    li   x1, 0xffffffff
    li   x2, 0x12345678
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 341
    li   x1, 0xfffffffe
    li   x2, 0x0
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 342
    li   x1, 0xfffffffe
    li   x2, 0x1
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 343
    li   x1, 0xfffffffe
    li   x2, 0x2
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 344
    li   x1, 0xfffffffe
    li   x2, 0xffffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 345
    li   x1, 0xfffffffe
    li   x2, 0xfffffffe
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 346
    li   x1, 0xfffffffe
    li   x2, 0x7fffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 347
    li   x1, 0xfffffffe
    li   x2, 0x80000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 348
    li   x1, 0xfffffffe
    li   x2, 0x40000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 349
    li   x1, 0xfffffffe
    li   x2, 0xc0000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 350
    li   x1, 0xfffffffe
    li   x2, 0x12345678
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 351
    li   x1, 0x7fffffff
    li   x2, 0x0
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 352
    li   x1, 0x7fffffff
    li   x2, 0x1
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 353
    li   x1, 0x7fffffff
    li   x2, 0x2
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 354
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 355
    li   x1, 0x7fffffff
    li   x2, 0xfffffffe
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 356
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 357
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 358
    li   x1, 0x7fffffff
    li   x2, 0x40000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 359
    li   x1, 0x7fffffff
    li   x2, 0xc0000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 360
    li   x1, 0x7fffffff
    li   x2, 0x12345678
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 361
    li   x1, 0x80000000
    li   x2, 0x0
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 362
    li   x1, 0x80000000
    li   x2, 0x1
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 363
    li   x1, 0x80000000
    li   x2, 0x2
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 364
    li   x1, 0x80000000
    li   x2, 0xffffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 365
    li   x1, 0x80000000
    li   x2, 0xfffffffe
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 366
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 367
    li   x1, 0x80000000
    li   x2, 0x80000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 368
    li   x1, 0x80000000
    li   x2, 0x40000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 369
    li   x1, 0x80000000
    li   x2, 0xc0000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 370
    li   x1, 0x80000000
    li   x2, 0x12345678
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 371
    li   x1, 0x40000000
    li   x2, 0x0
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 372
    li   x1, 0x40000000
    li   x2, 0x1
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 373
    li   x1, 0x40000000
    li   x2, 0x2
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 374
    li   x1, 0x40000000
    li   x2, 0xffffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 375
    li   x1, 0x40000000
    li   x2, 0xfffffffe
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 376
    li   x1, 0x40000000
    li   x2, 0x7fffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 377
    li   x1, 0x40000000
    li   x2, 0x80000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 378
    li   x1, 0x40000000
    li   x2, 0x40000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 379
    li   x1, 0x40000000
    li   x2, 0xc0000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 380
    li   x1, 0x40000000
    li   x2, 0x12345678
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 381
    li   x1, 0xc0000000
    li   x2, 0x0
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 382
    li   x1, 0xc0000000
    li   x2, 0x1
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 383
    li   x1, 0xc0000000
    li   x2, 0x2
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 384
    li   x1, 0xc0000000
    li   x2, 0xffffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 385
    li   x1, 0xc0000000
    li   x2, 0xfffffffe
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 386
    li   x1, 0xc0000000
    li   x2, 0x7fffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 387
    li   x1, 0xc0000000
    li   x2, 0x80000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 388
    li   x1, 0xc0000000
    li   x2, 0x40000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 389
    li   x1, 0xc0000000
    li   x2, 0xc0000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 390
    li   x1, 0xc0000000
    li   x2, 0x12345678
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 391
    li   x1, 0x12345678
    li   x2, 0x0
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 392
    li   x1, 0x12345678
    li   x2, 0x1
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 393
    li   x1, 0x12345678
    li   x2, 0x2
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 394
    li   x1, 0x12345678
    li   x2, 0xffffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 395
    li   x1, 0x12345678
    li   x2, 0xfffffffe
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 396
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 397
    li   x1, 0x12345678
    li   x2, 0x80000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 398
    li   x1, 0x12345678
    li   x2, 0x40000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 399
    li   x1, 0x12345678
    li   x2, 0xc0000000
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 400
    li   x1, 0x12345678
    li   x2, 0x12345678
    li   x3, 0
    bge  x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 401
    li   x1, 0x0
    li   x2, 0x0
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 402
    li   x1, 0x0
    li   x2, 0x1
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 403
    li   x1, 0x0
    li   x2, 0x2
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 404
    li   x1, 0x0
    li   x2, 0xffffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 405
    li   x1, 0x0
    li   x2, 0xfffffffe
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 406
    li   x1, 0x0
    li   x2, 0x7fffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 407
    li   x1, 0x0
    li   x2, 0x80000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 408
    li   x1, 0x0
    li   x2, 0x40000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 409
    li   x1, 0x0
    li   x2, 0xc0000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 410
    li   x1, 0x0
    li   x2, 0x12345678
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 411
    li   x1, 0x1
    li   x2, 0x0
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 412
    li   x1, 0x1
    li   x2, 0x1
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 413
    li   x1, 0x1
    li   x2, 0x2
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 414
    li   x1, 0x1
    li   x2, 0xffffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 415
    li   x1, 0x1
    li   x2, 0xfffffffe
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 416
    li   x1, 0x1
    li   x2, 0x7fffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 417
    li   x1, 0x1
    li   x2, 0x80000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 418
    li   x1, 0x1
    li   x2, 0x40000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 419
    li   x1, 0x1
    li   x2, 0xc0000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 420
    li   x1, 0x1
    li   x2, 0x12345678
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 421
    li   x1, 0x2
    li   x2, 0x0
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 422
    li   x1, 0x2
    li   x2, 0x1
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 423
    li   x1, 0x2
    li   x2, 0x2
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 424
    li   x1, 0x2
    li   x2, 0xffffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 425
    li   x1, 0x2
    li   x2, 0xfffffffe
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 426
    li   x1, 0x2
    li   x2, 0x7fffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 427
    li   x1, 0x2
    li   x2, 0x80000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 428
    li   x1, 0x2
    li   x2, 0x40000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 429
    li   x1, 0x2
    li   x2, 0xc0000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 430
    li   x1, 0x2
    li   x2, 0x12345678
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 431
    li   x1, 0xffffffff
    li   x2, 0x0
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 432
    li   x1, 0xffffffff
    li   x2, 0x1
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 433
    li   x1, 0xffffffff
    li   x2, 0x2
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 434
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 435
    li   x1, 0xffffffff
    li   x2, 0xfffffffe
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 436
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 437
    li   x1, 0xffffffff
    li   x2, 0x80000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 438
    li   x1, 0xffffffff
    li   x2, 0x40000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 439
    li   x1, 0xffffffff
    li   x2, 0xc0000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 440
    li   x1, 0xffffffff
    li   x2, 0x12345678
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 441
    li   x1, 0xfffffffe
    li   x2, 0x0
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 442
    li   x1, 0xfffffffe
    li   x2, 0x1
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 443
    li   x1, 0xfffffffe
    li   x2, 0x2
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 444
    li   x1, 0xfffffffe
    li   x2, 0xffffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 445
    li   x1, 0xfffffffe
    li   x2, 0xfffffffe
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 446
    li   x1, 0xfffffffe
    li   x2, 0x7fffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 447
    li   x1, 0xfffffffe
    li   x2, 0x80000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 448
    li   x1, 0xfffffffe
    li   x2, 0x40000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 449
    li   x1, 0xfffffffe
    li   x2, 0xc0000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 450
    li   x1, 0xfffffffe
    li   x2, 0x12345678
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 451
    li   x1, 0x7fffffff
    li   x2, 0x0
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 452
    li   x1, 0x7fffffff
    li   x2, 0x1
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 453
    li   x1, 0x7fffffff
    li   x2, 0x2
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 454
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 455
    li   x1, 0x7fffffff
    li   x2, 0xfffffffe
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 456
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 457
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 458
    li   x1, 0x7fffffff
    li   x2, 0x40000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 459
    li   x1, 0x7fffffff
    li   x2, 0xc0000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 460
    li   x1, 0x7fffffff
    li   x2, 0x12345678
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 461
    li   x1, 0x80000000
    li   x2, 0x0
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 462
    li   x1, 0x80000000
    li   x2, 0x1
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 463
    li   x1, 0x80000000
    li   x2, 0x2
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 464
    li   x1, 0x80000000
    li   x2, 0xffffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 465
    li   x1, 0x80000000
    li   x2, 0xfffffffe
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 466
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 467
    li   x1, 0x80000000
    li   x2, 0x80000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 468
    li   x1, 0x80000000
    li   x2, 0x40000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 469
    li   x1, 0x80000000
    li   x2, 0xc0000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 470
    li   x1, 0x80000000
    li   x2, 0x12345678
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 471
    li   x1, 0x40000000
    li   x2, 0x0
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 472
    li   x1, 0x40000000
    li   x2, 0x1
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 473
    li   x1, 0x40000000
    li   x2, 0x2
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 474
    li   x1, 0x40000000
    li   x2, 0xffffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 475
    li   x1, 0x40000000
    li   x2, 0xfffffffe
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 476
    li   x1, 0x40000000
    li   x2, 0x7fffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 477
    li   x1, 0x40000000
    li   x2, 0x80000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 478
    li   x1, 0x40000000
    li   x2, 0x40000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 479
    li   x1, 0x40000000
    li   x2, 0xc0000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 480
    li   x1, 0x40000000
    li   x2, 0x12345678
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 481
    li   x1, 0xc0000000
    li   x2, 0x0
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 482
    li   x1, 0xc0000000
    li   x2, 0x1
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 483
    li   x1, 0xc0000000
    li   x2, 0x2
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 484
    li   x1, 0xc0000000
    li   x2, 0xffffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 485
    li   x1, 0xc0000000
    li   x2, 0xfffffffe
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 486
    li   x1, 0xc0000000
    li   x2, 0x7fffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 487
    li   x1, 0xc0000000
    li   x2, 0x80000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 488
    li   x1, 0xc0000000
    li   x2, 0x40000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 489
    li   x1, 0xc0000000
    li   x2, 0xc0000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 490
    li   x1, 0xc0000000
    li   x2, 0x12345678
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 491
    li   x1, 0x12345678
    li   x2, 0x0
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 492
    li   x1, 0x12345678
    li   x2, 0x1
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 493
    li   x1, 0x12345678
    li   x2, 0x2
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 494
    li   x1, 0x12345678
    li   x2, 0xffffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 495
    li   x1, 0x12345678
    li   x2, 0xfffffffe
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 496
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 497
    li   x1, 0x12345678
    li   x2, 0x80000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 498
    li   x1, 0x12345678
    li   x2, 0x40000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 499
    li   x1, 0x12345678
    li   x2, 0xc0000000
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 500
    li   x1, 0x12345678
    li   x2, 0x12345678
    li   x3, 0
    bltu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 501
    li   x1, 0x0
    li   x2, 0x0
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 502
    li   x1, 0x0
    li   x2, 0x1
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 503
    li   x1, 0x0
    li   x2, 0x2
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 504
    li   x1, 0x0
    li   x2, 0xffffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 505
    li   x1, 0x0
    li   x2, 0xfffffffe
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 506
    li   x1, 0x0
    li   x2, 0x7fffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 507
    li   x1, 0x0
    li   x2, 0x80000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 508
    li   x1, 0x0
    li   x2, 0x40000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 509
    li   x1, 0x0
    li   x2, 0xc0000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 510
    li   x1, 0x0
    li   x2, 0x12345678
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 511
    li   x1, 0x1
    li   x2, 0x0
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 512
    li   x1, 0x1
    li   x2, 0x1
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 513
    li   x1, 0x1
    li   x2, 0x2
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 514
    li   x1, 0x1
    li   x2, 0xffffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 515
    li   x1, 0x1
    li   x2, 0xfffffffe
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 516
    li   x1, 0x1
    li   x2, 0x7fffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 517
    li   x1, 0x1
    li   x2, 0x80000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 518
    li   x1, 0x1
    li   x2, 0x40000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 519
    li   x1, 0x1
    li   x2, 0xc0000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 520
    li   x1, 0x1
    li   x2, 0x12345678
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 521
    li   x1, 0x2
    li   x2, 0x0
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 522
    li   x1, 0x2
    li   x2, 0x1
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 523
    li   x1, 0x2
    li   x2, 0x2
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 524
    li   x1, 0x2
    li   x2, 0xffffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 525
    li   x1, 0x2
    li   x2, 0xfffffffe
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 526
    li   x1, 0x2
    li   x2, 0x7fffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 527
    li   x1, 0x2
    li   x2, 0x80000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 528
    li   x1, 0x2
    li   x2, 0x40000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 529
    li   x1, 0x2
    li   x2, 0xc0000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 530
    li   x1, 0x2
    li   x2, 0x12345678
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 531
    li   x1, 0xffffffff
    li   x2, 0x0
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 532
    li   x1, 0xffffffff
    li   x2, 0x1
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 533
    li   x1, 0xffffffff
    li   x2, 0x2
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 534
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 535
    li   x1, 0xffffffff
    li   x2, 0xfffffffe
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 536
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 537
    li   x1, 0xffffffff
    li   x2, 0x80000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 538
    li   x1, 0xffffffff
    li   x2, 0x40000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 539
    li   x1, 0xffffffff
    li   x2, 0xc0000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 540
    li   x1, 0xffffffff
    li   x2, 0x12345678
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 541
    li   x1, 0xfffffffe
    li   x2, 0x0
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 542
    li   x1, 0xfffffffe
    li   x2, 0x1
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 543
    li   x1, 0xfffffffe
    li   x2, 0x2
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 544
    li   x1, 0xfffffffe
    li   x2, 0xffffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 545
    li   x1, 0xfffffffe
    li   x2, 0xfffffffe
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 546
    li   x1, 0xfffffffe
    li   x2, 0x7fffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 547
    li   x1, 0xfffffffe
    li   x2, 0x80000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 548
    li   x1, 0xfffffffe
    li   x2, 0x40000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 549
    li   x1, 0xfffffffe
    li   x2, 0xc0000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 550
    li   x1, 0xfffffffe
    li   x2, 0x12345678
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 551
    li   x1, 0x7fffffff
    li   x2, 0x0
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 552
    li   x1, 0x7fffffff
    li   x2, 0x1
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 553
    li   x1, 0x7fffffff
    li   x2, 0x2
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 554
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 555
    li   x1, 0x7fffffff
    li   x2, 0xfffffffe
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 556
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 557
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 558
    li   x1, 0x7fffffff
    li   x2, 0x40000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 559
    li   x1, 0x7fffffff
    li   x2, 0xc0000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 560
    li   x1, 0x7fffffff
    li   x2, 0x12345678
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 561
    li   x1, 0x80000000
    li   x2, 0x0
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 562
    li   x1, 0x80000000
    li   x2, 0x1
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 563
    li   x1, 0x80000000
    li   x2, 0x2
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 564
    li   x1, 0x80000000
    li   x2, 0xffffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 565
    li   x1, 0x80000000
    li   x2, 0xfffffffe
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 566
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 567
    li   x1, 0x80000000
    li   x2, 0x80000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 568
    li   x1, 0x80000000
    li   x2, 0x40000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 569
    li   x1, 0x80000000
    li   x2, 0xc0000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 570
    li   x1, 0x80000000
    li   x2, 0x12345678
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 571
    li   x1, 0x40000000
    li   x2, 0x0
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 572
    li   x1, 0x40000000
    li   x2, 0x1
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 573
    li   x1, 0x40000000
    li   x2, 0x2
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 574
    li   x1, 0x40000000
    li   x2, 0xffffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 575
    li   x1, 0x40000000
    li   x2, 0xfffffffe
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 576
    li   x1, 0x40000000
    li   x2, 0x7fffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 577
    li   x1, 0x40000000
    li   x2, 0x80000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 578
    li   x1, 0x40000000
    li   x2, 0x40000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 579
    li   x1, 0x40000000
    li   x2, 0xc0000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 580
    li   x1, 0x40000000
    li   x2, 0x12345678
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 581
    li   x1, 0xc0000000
    li   x2, 0x0
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 582
    li   x1, 0xc0000000
    li   x2, 0x1
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 583
    li   x1, 0xc0000000
    li   x2, 0x2
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 584
    li   x1, 0xc0000000
    li   x2, 0xffffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 585
    li   x1, 0xc0000000
    li   x2, 0xfffffffe
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 586
    li   x1, 0xc0000000
    li   x2, 0x7fffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 587
    li   x1, 0xc0000000
    li   x2, 0x80000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 588
    li   x1, 0xc0000000
    li   x2, 0x40000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 589
    li   x1, 0xc0000000
    li   x2, 0xc0000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 590
    li   x1, 0xc0000000
    li   x2, 0x12345678
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 591
    li   x1, 0x12345678
    li   x2, 0x0
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 592
    li   x1, 0x12345678
    li   x2, 0x1
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 593
    li   x1, 0x12345678
    li   x2, 0x2
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 594
    li   x1, 0x12345678
    li   x2, 0xffffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 595
    li   x1, 0x12345678
    li   x2, 0xfffffffe
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 596
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 597
    li   x1, 0x12345678
    li   x2, 0x80000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 598
    li   x1, 0x12345678
    li   x2, 0x40000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 599
    li   x1, 0x12345678
    li   x2, 0xc0000000
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 0, 600
    li   x1, 0x12345678
    li   x2, 0x12345678
    li   x3, 0
    bgeu x1, x2, 1f
    j    2f
1:  li   x3, 1
2:  CHECK x3, 1, 601
    j    test_pass
    PASS_FAIL_TAIL
