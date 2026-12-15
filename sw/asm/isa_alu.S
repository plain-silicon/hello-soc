# ALU operations against boundary operands (wrap-around, signed vs unsigned,
# shift amounts including 32 and above). Expected values are computed from the
# RISC-V definition, not from the RTL.
#include "check.h"
.section .text.start
.globl _start
_start:
    li   x1, 0x0
    li   x2, 0x0
    add  x3, x1, x2
    CHECK x3, 0x0, 2
    li   x1, 0x0
    li   x2, 0x1
    add  x3, x1, x2
    CHECK x3, 0x1, 3
    li   x1, 0x0
    li   x2, 0x1f
    add  x3, x1, x2
    CHECK x3, 0x1f, 4
    li   x1, 0x0
    li   x2, 0x20
    add  x3, x1, x2
    CHECK x3, 0x20, 5
    li   x1, 0x0
    li   x2, 0xffffffff
    add  x3, x1, x2
    CHECK x3, 0xffffffff, 6
    li   x1, 0x0
    li   x2, 0x80000000
    add  x3, x1, x2
    CHECK x3, 0x80000000, 7
    li   x1, 0x0
    li   x2, 0x7fffffff
    add  x3, x1, x2
    CHECK x3, 0x7fffffff, 8
    li   x1, 0x1
    li   x2, 0x0
    add  x3, x1, x2
    CHECK x3, 0x1, 9
    li   x1, 0x1
    li   x2, 0x1
    add  x3, x1, x2
    CHECK x3, 0x2, 10
    li   x1, 0x1
    li   x2, 0x1f
    add  x3, x1, x2
    CHECK x3, 0x20, 11
    li   x1, 0x1
    li   x2, 0x20
    add  x3, x1, x2
    CHECK x3, 0x21, 12
    li   x1, 0x1
    li   x2, 0xffffffff
    add  x3, x1, x2
    CHECK x3, 0x0, 13
    li   x1, 0x1
    li   x2, 0x80000000
    add  x3, x1, x2
    CHECK x3, 0x80000001, 14
    li   x1, 0x1
    li   x2, 0x7fffffff
    add  x3, x1, x2
    CHECK x3, 0x80000000, 15
    li   x1, 0xffffffff
    li   x2, 0x0
    add  x3, x1, x2
    CHECK x3, 0xffffffff, 16
    li   x1, 0xffffffff
    li   x2, 0x1
    add  x3, x1, x2
    CHECK x3, 0x0, 17
    li   x1, 0xffffffff
    li   x2, 0x1f
    add  x3, x1, x2
    CHECK x3, 0x1e, 18
    li   x1, 0xffffffff
    li   x2, 0x20
    add  x3, x1, x2
    CHECK x3, 0x1f, 19
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    add  x3, x1, x2
    CHECK x3, 0xfffffffe, 20
    li   x1, 0xffffffff
    li   x2, 0x80000000
    add  x3, x1, x2
    CHECK x3, 0x7fffffff, 21
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    add  x3, x1, x2
    CHECK x3, 0x7ffffffe, 22
    li   x1, 0x7fffffff
    li   x2, 0x0
    add  x3, x1, x2
    CHECK x3, 0x7fffffff, 23
    li   x1, 0x7fffffff
    li   x2, 0x1
    add  x3, x1, x2
    CHECK x3, 0x80000000, 24
    li   x1, 0x7fffffff
    li   x2, 0x1f
    add  x3, x1, x2
    CHECK x3, 0x8000001e, 25
    li   x1, 0x7fffffff
    li   x2, 0x20
    add  x3, x1, x2
    CHECK x3, 0x8000001f, 26
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    add  x3, x1, x2
    CHECK x3, 0x7ffffffe, 27
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    add  x3, x1, x2
    CHECK x3, 0xffffffff, 28
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    add  x3, x1, x2
    CHECK x3, 0xfffffffe, 29
    li   x1, 0x80000000
    li   x2, 0x0
    add  x3, x1, x2
    CHECK x3, 0x80000000, 30
    li   x1, 0x80000000
    li   x2, 0x1
    add  x3, x1, x2
    CHECK x3, 0x80000001, 31
    li   x1, 0x80000000
    li   x2, 0x1f
    add  x3, x1, x2
    CHECK x3, 0x8000001f, 32
    li   x1, 0x80000000
    li   x2, 0x20
    add  x3, x1, x2
    CHECK x3, 0x80000020, 33
    li   x1, 0x80000000
    li   x2, 0xffffffff
    add  x3, x1, x2
    CHECK x3, 0x7fffffff, 34
    li   x1, 0x80000000
    li   x2, 0x80000000
    add  x3, x1, x2
    CHECK x3, 0x0, 35
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    add  x3, x1, x2
    CHECK x3, 0xffffffff, 36
    li   x1, 0x12345678
    li   x2, 0x0
    add  x3, x1, x2
    CHECK x3, 0x12345678, 37
    li   x1, 0x12345678
    li   x2, 0x1
    add  x3, x1, x2
    CHECK x3, 0x12345679, 38
    li   x1, 0x12345678
    li   x2, 0x1f
    add  x3, x1, x2
    CHECK x3, 0x12345697, 39
    li   x1, 0x12345678
    li   x2, 0x20
    add  x3, x1, x2
    CHECK x3, 0x12345698, 40
    li   x1, 0x12345678
    li   x2, 0xffffffff
    add  x3, x1, x2
    CHECK x3, 0x12345677, 41
    li   x1, 0x12345678
    li   x2, 0x80000000
    add  x3, x1, x2
    CHECK x3, 0x92345678, 42
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    add  x3, x1, x2
    CHECK x3, 0x92345677, 43
    li   x1, 0x0
    li   x2, 0x0
    sub  x3, x1, x2
    CHECK x3, 0x0, 44
    li   x1, 0x0
    li   x2, 0x1
    sub  x3, x1, x2
    CHECK x3, 0xffffffff, 45
    li   x1, 0x0
    li   x2, 0x1f
    sub  x3, x1, x2
    CHECK x3, 0xffffffe1, 46
    li   x1, 0x0
    li   x2, 0x20
    sub  x3, x1, x2
    CHECK x3, 0xffffffe0, 47
    li   x1, 0x0
    li   x2, 0xffffffff
    sub  x3, x1, x2
    CHECK x3, 0x1, 48
    li   x1, 0x0
    li   x2, 0x80000000
    sub  x3, x1, x2
    CHECK x3, 0x80000000, 49
    li   x1, 0x0
    li   x2, 0x7fffffff
    sub  x3, x1, x2
    CHECK x3, 0x80000001, 50
    li   x1, 0x1
    li   x2, 0x0
    sub  x3, x1, x2
    CHECK x3, 0x1, 51
    li   x1, 0x1
    li   x2, 0x1
    sub  x3, x1, x2
    CHECK x3, 0x0, 52
    li   x1, 0x1
    li   x2, 0x1f
    sub  x3, x1, x2
    CHECK x3, 0xffffffe2, 53
    li   x1, 0x1
    li   x2, 0x20
    sub  x3, x1, x2
    CHECK x3, 0xffffffe1, 54
    li   x1, 0x1
    li   x2, 0xffffffff
    sub  x3, x1, x2
    CHECK x3, 0x2, 55
    li   x1, 0x1
    li   x2, 0x80000000
    sub  x3, x1, x2
    CHECK x3, 0x80000001, 56
    li   x1, 0x1
    li   x2, 0x7fffffff
    sub  x3, x1, x2
    CHECK x3, 0x80000002, 57
    li   x1, 0xffffffff
    li   x2, 0x0
    sub  x3, x1, x2
    CHECK x3, 0xffffffff, 58
    li   x1, 0xffffffff
    li   x2, 0x1
    sub  x3, x1, x2
    CHECK x3, 0xfffffffe, 59
    li   x1, 0xffffffff
    li   x2, 0x1f
    sub  x3, x1, x2
    CHECK x3, 0xffffffe0, 60
    li   x1, 0xffffffff
    li   x2, 0x20
    sub  x3, x1, x2
    CHECK x3, 0xffffffdf, 61
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    sub  x3, x1, x2
    CHECK x3, 0x0, 62
    li   x1, 0xffffffff
    li   x2, 0x80000000
    sub  x3, x1, x2
    CHECK x3, 0x7fffffff, 63
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    sub  x3, x1, x2
    CHECK x3, 0x80000000, 64
    li   x1, 0x7fffffff
    li   x2, 0x0
    sub  x3, x1, x2
    CHECK x3, 0x7fffffff, 65
    li   x1, 0x7fffffff
    li   x2, 0x1
    sub  x3, x1, x2
    CHECK x3, 0x7ffffffe, 66
    li   x1, 0x7fffffff
    li   x2, 0x1f
    sub  x3, x1, x2
    CHECK x3, 0x7fffffe0, 67
    li   x1, 0x7fffffff
    li   x2, 0x20
    sub  x3, x1, x2
    CHECK x3, 0x7fffffdf, 68
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    sub  x3, x1, x2
    CHECK x3, 0x80000000, 69
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    sub  x3, x1, x2
    CHECK x3, 0xffffffff, 70
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    sub  x3, x1, x2
    CHECK x3, 0x0, 71
    li   x1, 0x80000000
    li   x2, 0x0
    sub  x3, x1, x2
    CHECK x3, 0x80000000, 72
    li   x1, 0x80000000
    li   x2, 0x1
    sub  x3, x1, x2
    CHECK x3, 0x7fffffff, 73
    li   x1, 0x80000000
    li   x2, 0x1f
    sub  x3, x1, x2
    CHECK x3, 0x7fffffe1, 74
    li   x1, 0x80000000
    li   x2, 0x20
    sub  x3, x1, x2
    CHECK x3, 0x7fffffe0, 75
    li   x1, 0x80000000
    li   x2, 0xffffffff
    sub  x3, x1, x2
    CHECK x3, 0x80000001, 76
    li   x1, 0x80000000
    li   x2, 0x80000000
    sub  x3, x1, x2
    CHECK x3, 0x0, 77
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    sub  x3, x1, x2
    CHECK x3, 0x1, 78
    li   x1, 0x12345678
    li   x2, 0x0
    sub  x3, x1, x2
    CHECK x3, 0x12345678, 79
    li   x1, 0x12345678
    li   x2, 0x1
    sub  x3, x1, x2
    CHECK x3, 0x12345677, 80
    li   x1, 0x12345678
    li   x2, 0x1f
    sub  x3, x1, x2
    CHECK x3, 0x12345659, 81
    li   x1, 0x12345678
    li   x2, 0x20
    sub  x3, x1, x2
    CHECK x3, 0x12345658, 82
    li   x1, 0x12345678
    li   x2, 0xffffffff
    sub  x3, x1, x2
    CHECK x3, 0x12345679, 83
    li   x1, 0x12345678
    li   x2, 0x80000000
    sub  x3, x1, x2
    CHECK x3, 0x92345678, 84
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    sub  x3, x1, x2
    CHECK x3, 0x92345679, 85
    li   x1, 0x0
    li   x2, 0x0
    and  x3, x1, x2
    CHECK x3, 0x0, 86
    li   x1, 0x0
    li   x2, 0x1
    and  x3, x1, x2
    CHECK x3, 0x0, 87
    li   x1, 0x0
    li   x2, 0x1f
    and  x3, x1, x2
    CHECK x3, 0x0, 88
    li   x1, 0x0
    li   x2, 0x20
    and  x3, x1, x2
    CHECK x3, 0x0, 89
    li   x1, 0x0
    li   x2, 0xffffffff
    and  x3, x1, x2
    CHECK x3, 0x0, 90
    li   x1, 0x0
    li   x2, 0x80000000
    and  x3, x1, x2
    CHECK x3, 0x0, 91
    li   x1, 0x0
    li   x2, 0x7fffffff
    and  x3, x1, x2
    CHECK x3, 0x0, 92
    li   x1, 0x1
    li   x2, 0x0
    and  x3, x1, x2
    CHECK x3, 0x0, 93
    li   x1, 0x1
    li   x2, 0x1
    and  x3, x1, x2
    CHECK x3, 0x1, 94
    li   x1, 0x1
    li   x2, 0x1f
    and  x3, x1, x2
    CHECK x3, 0x1, 95
    li   x1, 0x1
    li   x2, 0x20
    and  x3, x1, x2
    CHECK x3, 0x0, 96
    li   x1, 0x1
    li   x2, 0xffffffff
    and  x3, x1, x2
    CHECK x3, 0x1, 97
    li   x1, 0x1
    li   x2, 0x80000000
    and  x3, x1, x2
    CHECK x3, 0x0, 98
    li   x1, 0x1
    li   x2, 0x7fffffff
    and  x3, x1, x2
    CHECK x3, 0x1, 99
    li   x1, 0xffffffff
    li   x2, 0x0
    and  x3, x1, x2
    CHECK x3, 0x0, 100
    li   x1, 0xffffffff
    li   x2, 0x1
    and  x3, x1, x2
    CHECK x3, 0x1, 101
    li   x1, 0xffffffff
    li   x2, 0x1f
    and  x3, x1, x2
    CHECK x3, 0x1f, 102
    li   x1, 0xffffffff
    li   x2, 0x20
    and  x3, x1, x2
    CHECK x3, 0x20, 103
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    and  x3, x1, x2
    CHECK x3, 0xffffffff, 104
    li   x1, 0xffffffff
    li   x2, 0x80000000
    and  x3, x1, x2
    CHECK x3, 0x80000000, 105
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    and  x3, x1, x2
    CHECK x3, 0x7fffffff, 106
    li   x1, 0x7fffffff
    li   x2, 0x0
    and  x3, x1, x2
    CHECK x3, 0x0, 107
    li   x1, 0x7fffffff
    li   x2, 0x1
    and  x3, x1, x2
    CHECK x3, 0x1, 108
    li   x1, 0x7fffffff
    li   x2, 0x1f
    and  x3, x1, x2
    CHECK x3, 0x1f, 109
    li   x1, 0x7fffffff
    li   x2, 0x20
    and  x3, x1, x2
    CHECK x3, 0x20, 110
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    and  x3, x1, x2
    CHECK x3, 0x7fffffff, 111
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    and  x3, x1, x2
    CHECK x3, 0x0, 112
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    and  x3, x1, x2
    CHECK x3, 0x7fffffff, 113
    li   x1, 0x80000000
    li   x2, 0x0
    and  x3, x1, x2
    CHECK x3, 0x0, 114
    li   x1, 0x80000000
    li   x2, 0x1
    and  x3, x1, x2
    CHECK x3, 0x0, 115
    li   x1, 0x80000000
    li   x2, 0x1f
    and  x3, x1, x2
    CHECK x3, 0x0, 116
    li   x1, 0x80000000
    li   x2, 0x20
    and  x3, x1, x2
    CHECK x3, 0x0, 117
    li   x1, 0x80000000
    li   x2, 0xffffffff
    and  x3, x1, x2
    CHECK x3, 0x80000000, 118
    li   x1, 0x80000000
    li   x2, 0x80000000
    and  x3, x1, x2
    CHECK x3, 0x80000000, 119
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    and  x3, x1, x2
    CHECK x3, 0x0, 120
    li   x1, 0x12345678
    li   x2, 0x0
    and  x3, x1, x2
    CHECK x3, 0x0, 121
    li   x1, 0x12345678
    li   x2, 0x1
    and  x3, x1, x2
    CHECK x3, 0x0, 122
    li   x1, 0x12345678
    li   x2, 0x1f
    and  x3, x1, x2
    CHECK x3, 0x18, 123
    li   x1, 0x12345678
    li   x2, 0x20
    and  x3, x1, x2
    CHECK x3, 0x20, 124
    li   x1, 0x12345678
    li   x2, 0xffffffff
    and  x3, x1, x2
    CHECK x3, 0x12345678, 125
    li   x1, 0x12345678
    li   x2, 0x80000000
    and  x3, x1, x2
    CHECK x3, 0x0, 126
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    and  x3, x1, x2
    CHECK x3, 0x12345678, 127
    li   x1, 0x0
    li   x2, 0x0
    or   x3, x1, x2
    CHECK x3, 0x0, 128
    li   x1, 0x0
    li   x2, 0x1
    or   x3, x1, x2
    CHECK x3, 0x1, 129
    li   x1, 0x0
    li   x2, 0x1f
    or   x3, x1, x2
    CHECK x3, 0x1f, 130
    li   x1, 0x0
    li   x2, 0x20
    or   x3, x1, x2
    CHECK x3, 0x20, 131
    li   x1, 0x0
    li   x2, 0xffffffff
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 132
    li   x1, 0x0
    li   x2, 0x80000000
    or   x3, x1, x2
    CHECK x3, 0x80000000, 133
    li   x1, 0x0
    li   x2, 0x7fffffff
    or   x3, x1, x2
    CHECK x3, 0x7fffffff, 134
    li   x1, 0x1
    li   x2, 0x0
    or   x3, x1, x2
    CHECK x3, 0x1, 135
    li   x1, 0x1
    li   x2, 0x1
    or   x3, x1, x2
    CHECK x3, 0x1, 136
    li   x1, 0x1
    li   x2, 0x1f
    or   x3, x1, x2
    CHECK x3, 0x1f, 137
    li   x1, 0x1
    li   x2, 0x20
    or   x3, x1, x2
    CHECK x3, 0x21, 138
    li   x1, 0x1
    li   x2, 0xffffffff
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 139
    li   x1, 0x1
    li   x2, 0x80000000
    or   x3, x1, x2
    CHECK x3, 0x80000001, 140
    li   x1, 0x1
    li   x2, 0x7fffffff
    or   x3, x1, x2
    CHECK x3, 0x7fffffff, 141
    li   x1, 0xffffffff
    li   x2, 0x0
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 142
    li   x1, 0xffffffff
    li   x2, 0x1
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 143
    li   x1, 0xffffffff
    li   x2, 0x1f
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 144
    li   x1, 0xffffffff
    li   x2, 0x20
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 145
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 146
    li   x1, 0xffffffff
    li   x2, 0x80000000
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 147
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 148
    li   x1, 0x7fffffff
    li   x2, 0x0
    or   x3, x1, x2
    CHECK x3, 0x7fffffff, 149
    li   x1, 0x7fffffff
    li   x2, 0x1
    or   x3, x1, x2
    CHECK x3, 0x7fffffff, 150
    li   x1, 0x7fffffff
    li   x2, 0x1f
    or   x3, x1, x2
    CHECK x3, 0x7fffffff, 151
    li   x1, 0x7fffffff
    li   x2, 0x20
    or   x3, x1, x2
    CHECK x3, 0x7fffffff, 152
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 153
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 154
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    or   x3, x1, x2
    CHECK x3, 0x7fffffff, 155
    li   x1, 0x80000000
    li   x2, 0x0
    or   x3, x1, x2
    CHECK x3, 0x80000000, 156
    li   x1, 0x80000000
    li   x2, 0x1
    or   x3, x1, x2
    CHECK x3, 0x80000001, 157
    li   x1, 0x80000000
    li   x2, 0x1f
    or   x3, x1, x2
    CHECK x3, 0x8000001f, 158
    li   x1, 0x80000000
    li   x2, 0x20
    or   x3, x1, x2
    CHECK x3, 0x80000020, 159
    li   x1, 0x80000000
    li   x2, 0xffffffff
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 160
    li   x1, 0x80000000
    li   x2, 0x80000000
    or   x3, x1, x2
    CHECK x3, 0x80000000, 161
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 162
    li   x1, 0x12345678
    li   x2, 0x0
    or   x3, x1, x2
    CHECK x3, 0x12345678, 163
    li   x1, 0x12345678
    li   x2, 0x1
    or   x3, x1, x2
    CHECK x3, 0x12345679, 164
    li   x1, 0x12345678
    li   x2, 0x1f
    or   x3, x1, x2
    CHECK x3, 0x1234567f, 165
    li   x1, 0x12345678
    li   x2, 0x20
    or   x3, x1, x2
    CHECK x3, 0x12345678, 166
    li   x1, 0x12345678
    li   x2, 0xffffffff
    or   x3, x1, x2
    CHECK x3, 0xffffffff, 167
    li   x1, 0x12345678
    li   x2, 0x80000000
    or   x3, x1, x2
    CHECK x3, 0x92345678, 168
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    or   x3, x1, x2
    CHECK x3, 0x7fffffff, 169
    li   x1, 0x0
    li   x2, 0x0
    xor  x3, x1, x2
    CHECK x3, 0x0, 170
    li   x1, 0x0
    li   x2, 0x1
    xor  x3, x1, x2
    CHECK x3, 0x1, 171
    li   x1, 0x0
    li   x2, 0x1f
    xor  x3, x1, x2
    CHECK x3, 0x1f, 172
    li   x1, 0x0
    li   x2, 0x20
    xor  x3, x1, x2
    CHECK x3, 0x20, 173
    li   x1, 0x0
    li   x2, 0xffffffff
    xor  x3, x1, x2
    CHECK x3, 0xffffffff, 174
    li   x1, 0x0
    li   x2, 0x80000000
    xor  x3, x1, x2
    CHECK x3, 0x80000000, 175
    li   x1, 0x0
    li   x2, 0x7fffffff
    xor  x3, x1, x2
    CHECK x3, 0x7fffffff, 176
    li   x1, 0x1
    li   x2, 0x0
    xor  x3, x1, x2
    CHECK x3, 0x1, 177
    li   x1, 0x1
    li   x2, 0x1
    xor  x3, x1, x2
    CHECK x3, 0x0, 178
    li   x1, 0x1
    li   x2, 0x1f
    xor  x3, x1, x2
    CHECK x3, 0x1e, 179
    li   x1, 0x1
    li   x2, 0x20
    xor  x3, x1, x2
    CHECK x3, 0x21, 180
    li   x1, 0x1
    li   x2, 0xffffffff
    xor  x3, x1, x2
    CHECK x3, 0xfffffffe, 181
    li   x1, 0x1
    li   x2, 0x80000000
    xor  x3, x1, x2
    CHECK x3, 0x80000001, 182
    li   x1, 0x1
    li   x2, 0x7fffffff
    xor  x3, x1, x2
    CHECK x3, 0x7ffffffe, 183
    li   x1, 0xffffffff
    li   x2, 0x0
    xor  x3, x1, x2
    CHECK x3, 0xffffffff, 184
    li   x1, 0xffffffff
    li   x2, 0x1
    xor  x3, x1, x2
    CHECK x3, 0xfffffffe, 185
    li   x1, 0xffffffff
    li   x2, 0x1f
    xor  x3, x1, x2
    CHECK x3, 0xffffffe0, 186
    li   x1, 0xffffffff
    li   x2, 0x20
    xor  x3, x1, x2
    CHECK x3, 0xffffffdf, 187
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    xor  x3, x1, x2
    CHECK x3, 0x0, 188
    li   x1, 0xffffffff
    li   x2, 0x80000000
    xor  x3, x1, x2
    CHECK x3, 0x7fffffff, 189
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    xor  x3, x1, x2
    CHECK x3, 0x80000000, 190
    li   x1, 0x7fffffff
    li   x2, 0x0
    xor  x3, x1, x2
    CHECK x3, 0x7fffffff, 191
    li   x1, 0x7fffffff
    li   x2, 0x1
    xor  x3, x1, x2
    CHECK x3, 0x7ffffffe, 192
    li   x1, 0x7fffffff
    li   x2, 0x1f
    xor  x3, x1, x2
    CHECK x3, 0x7fffffe0, 193
    li   x1, 0x7fffffff
    li   x2, 0x20
    xor  x3, x1, x2
    CHECK x3, 0x7fffffdf, 194
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    xor  x3, x1, x2
    CHECK x3, 0x80000000, 195
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    xor  x3, x1, x2
    CHECK x3, 0xffffffff, 196
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    xor  x3, x1, x2
    CHECK x3, 0x0, 197
    li   x1, 0x80000000
    li   x2, 0x0
    xor  x3, x1, x2
    CHECK x3, 0x80000000, 198
    li   x1, 0x80000000
    li   x2, 0x1
    xor  x3, x1, x2
    CHECK x3, 0x80000001, 199
    li   x1, 0x80000000
    li   x2, 0x1f
    xor  x3, x1, x2
    CHECK x3, 0x8000001f, 200
    li   x1, 0x80000000
    li   x2, 0x20
    xor  x3, x1, x2
    CHECK x3, 0x80000020, 201
    li   x1, 0x80000000
    li   x2, 0xffffffff
    xor  x3, x1, x2
    CHECK x3, 0x7fffffff, 202
    li   x1, 0x80000000
    li   x2, 0x80000000
    xor  x3, x1, x2
    CHECK x3, 0x0, 203
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    xor  x3, x1, x2
    CHECK x3, 0xffffffff, 204
    li   x1, 0x12345678
    li   x2, 0x0
    xor  x3, x1, x2
    CHECK x3, 0x12345678, 205
    li   x1, 0x12345678
    li   x2, 0x1
    xor  x3, x1, x2
    CHECK x3, 0x12345679, 206
    li   x1, 0x12345678
    li   x2, 0x1f
    xor  x3, x1, x2
    CHECK x3, 0x12345667, 207
    li   x1, 0x12345678
    li   x2, 0x20
    xor  x3, x1, x2
    CHECK x3, 0x12345658, 208
    li   x1, 0x12345678
    li   x2, 0xffffffff
    xor  x3, x1, x2
    CHECK x3, 0xedcba987, 209
    li   x1, 0x12345678
    li   x2, 0x80000000
    xor  x3, x1, x2
    CHECK x3, 0x92345678, 210
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    xor  x3, x1, x2
    CHECK x3, 0x6dcba987, 211
    li   x1, 0x0
    li   x2, 0x0
    sll  x3, x1, x2
    CHECK x3, 0x0, 212
    li   x1, 0x0
    li   x2, 0x1
    sll  x3, x1, x2
    CHECK x3, 0x0, 213
    li   x1, 0x0
    li   x2, 0x1f
    sll  x3, x1, x2
    CHECK x3, 0x0, 214
    li   x1, 0x0
    li   x2, 0x20
    sll  x3, x1, x2
    CHECK x3, 0x0, 215
    li   x1, 0x0
    li   x2, 0xffffffff
    sll  x3, x1, x2
    CHECK x3, 0x0, 216
    li   x1, 0x0
    li   x2, 0x80000000
    sll  x3, x1, x2
    CHECK x3, 0x0, 217
    li   x1, 0x0
    li   x2, 0x7fffffff
    sll  x3, x1, x2
    CHECK x3, 0x0, 218
    li   x1, 0x1
    li   x2, 0x0
    sll  x3, x1, x2
    CHECK x3, 0x1, 219
    li   x1, 0x1
    li   x2, 0x1
    sll  x3, x1, x2
    CHECK x3, 0x2, 220
    li   x1, 0x1
    li   x2, 0x1f
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 221
    li   x1, 0x1
    li   x2, 0x20
    sll  x3, x1, x2
    CHECK x3, 0x1, 222
    li   x1, 0x1
    li   x2, 0xffffffff
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 223
    li   x1, 0x1
    li   x2, 0x80000000
    sll  x3, x1, x2
    CHECK x3, 0x1, 224
    li   x1, 0x1
    li   x2, 0x7fffffff
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 225
    li   x1, 0xffffffff
    li   x2, 0x0
    sll  x3, x1, x2
    CHECK x3, 0xffffffff, 226
    li   x1, 0xffffffff
    li   x2, 0x1
    sll  x3, x1, x2
    CHECK x3, 0xfffffffe, 227
    li   x1, 0xffffffff
    li   x2, 0x1f
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 228
    li   x1, 0xffffffff
    li   x2, 0x20
    sll  x3, x1, x2
    CHECK x3, 0xffffffff, 229
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 230
    li   x1, 0xffffffff
    li   x2, 0x80000000
    sll  x3, x1, x2
    CHECK x3, 0xffffffff, 231
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 232
    li   x1, 0x7fffffff
    li   x2, 0x0
    sll  x3, x1, x2
    CHECK x3, 0x7fffffff, 233
    li   x1, 0x7fffffff
    li   x2, 0x1
    sll  x3, x1, x2
    CHECK x3, 0xfffffffe, 234
    li   x1, 0x7fffffff
    li   x2, 0x1f
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 235
    li   x1, 0x7fffffff
    li   x2, 0x20
    sll  x3, x1, x2
    CHECK x3, 0x7fffffff, 236
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 237
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    sll  x3, x1, x2
    CHECK x3, 0x7fffffff, 238
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 239
    li   x1, 0x80000000
    li   x2, 0x0
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 240
    li   x1, 0x80000000
    li   x2, 0x1
    sll  x3, x1, x2
    CHECK x3, 0x0, 241
    li   x1, 0x80000000
    li   x2, 0x1f
    sll  x3, x1, x2
    CHECK x3, 0x0, 242
    li   x1, 0x80000000
    li   x2, 0x20
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 243
    li   x1, 0x80000000
    li   x2, 0xffffffff
    sll  x3, x1, x2
    CHECK x3, 0x0, 244
    li   x1, 0x80000000
    li   x2, 0x80000000
    sll  x3, x1, x2
    CHECK x3, 0x80000000, 245
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    sll  x3, x1, x2
    CHECK x3, 0x0, 246
    li   x1, 0x12345678
    li   x2, 0x0
    sll  x3, x1, x2
    CHECK x3, 0x12345678, 247
    li   x1, 0x12345678
    li   x2, 0x1
    sll  x3, x1, x2
    CHECK x3, 0x2468acf0, 248
    li   x1, 0x12345678
    li   x2, 0x1f
    sll  x3, x1, x2
    CHECK x3, 0x0, 249
    li   x1, 0x12345678
    li   x2, 0x20
    sll  x3, x1, x2
    CHECK x3, 0x12345678, 250
    li   x1, 0x12345678
    li   x2, 0xffffffff
    sll  x3, x1, x2
    CHECK x3, 0x0, 251
    li   x1, 0x12345678
    li   x2, 0x80000000
    sll  x3, x1, x2
    CHECK x3, 0x12345678, 252
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    sll  x3, x1, x2
    CHECK x3, 0x0, 253
    li   x1, 0x0
    li   x2, 0x0
    srl  x3, x1, x2
    CHECK x3, 0x0, 254
    li   x1, 0x0
    li   x2, 0x1
    srl  x3, x1, x2
    CHECK x3, 0x0, 255
    li   x1, 0x0
    li   x2, 0x1f
    srl  x3, x1, x2
    CHECK x3, 0x0, 256
    li   x1, 0x0
    li   x2, 0x20
    srl  x3, x1, x2
    CHECK x3, 0x0, 257
    li   x1, 0x0
    li   x2, 0xffffffff
    srl  x3, x1, x2
    CHECK x3, 0x0, 258
    li   x1, 0x0
    li   x2, 0x80000000
    srl  x3, x1, x2
    CHECK x3, 0x0, 259
    li   x1, 0x0
    li   x2, 0x7fffffff
    srl  x3, x1, x2
    CHECK x3, 0x0, 260
    li   x1, 0x1
    li   x2, 0x0
    srl  x3, x1, x2
    CHECK x3, 0x1, 261
    li   x1, 0x1
    li   x2, 0x1
    srl  x3, x1, x2
    CHECK x3, 0x0, 262
    li   x1, 0x1
    li   x2, 0x1f
    srl  x3, x1, x2
    CHECK x3, 0x0, 263
    li   x1, 0x1
    li   x2, 0x20
    srl  x3, x1, x2
    CHECK x3, 0x1, 264
    li   x1, 0x1
    li   x2, 0xffffffff
    srl  x3, x1, x2
    CHECK x3, 0x0, 265
    li   x1, 0x1
    li   x2, 0x80000000
    srl  x3, x1, x2
    CHECK x3, 0x1, 266
    li   x1, 0x1
    li   x2, 0x7fffffff
    srl  x3, x1, x2
    CHECK x3, 0x0, 267
    li   x1, 0xffffffff
    li   x2, 0x0
    srl  x3, x1, x2
    CHECK x3, 0xffffffff, 268
    li   x1, 0xffffffff
    li   x2, 0x1
    srl  x3, x1, x2
    CHECK x3, 0x7fffffff, 269
    li   x1, 0xffffffff
    li   x2, 0x1f
    srl  x3, x1, x2
    CHECK x3, 0x1, 270
    li   x1, 0xffffffff
    li   x2, 0x20
    srl  x3, x1, x2
    CHECK x3, 0xffffffff, 271
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    srl  x3, x1, x2
    CHECK x3, 0x1, 272
    li   x1, 0xffffffff
    li   x2, 0x80000000
    srl  x3, x1, x2
    CHECK x3, 0xffffffff, 273
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    srl  x3, x1, x2
    CHECK x3, 0x1, 274
    li   x1, 0x7fffffff
    li   x2, 0x0
    srl  x3, x1, x2
    CHECK x3, 0x7fffffff, 275
    li   x1, 0x7fffffff
    li   x2, 0x1
    srl  x3, x1, x2
    CHECK x3, 0x3fffffff, 276
    li   x1, 0x7fffffff
    li   x2, 0x1f
    srl  x3, x1, x2
    CHECK x3, 0x0, 277
    li   x1, 0x7fffffff
    li   x2, 0x20
    srl  x3, x1, x2
    CHECK x3, 0x7fffffff, 278
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    srl  x3, x1, x2
    CHECK x3, 0x0, 279
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    srl  x3, x1, x2
    CHECK x3, 0x7fffffff, 280
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    srl  x3, x1, x2
    CHECK x3, 0x0, 281
    li   x1, 0x80000000
    li   x2, 0x0
    srl  x3, x1, x2
    CHECK x3, 0x80000000, 282
    li   x1, 0x80000000
    li   x2, 0x1
    srl  x3, x1, x2
    CHECK x3, 0x40000000, 283
    li   x1, 0x80000000
    li   x2, 0x1f
    srl  x3, x1, x2
    CHECK x3, 0x1, 284
    li   x1, 0x80000000
    li   x2, 0x20
    srl  x3, x1, x2
    CHECK x3, 0x80000000, 285
    li   x1, 0x80000000
    li   x2, 0xffffffff
    srl  x3, x1, x2
    CHECK x3, 0x1, 286
    li   x1, 0x80000000
    li   x2, 0x80000000
    srl  x3, x1, x2
    CHECK x3, 0x80000000, 287
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    srl  x3, x1, x2
    CHECK x3, 0x1, 288
    li   x1, 0x12345678
    li   x2, 0x0
    srl  x3, x1, x2
    CHECK x3, 0x12345678, 289
    li   x1, 0x12345678
    li   x2, 0x1
    srl  x3, x1, x2
    CHECK x3, 0x91a2b3c, 290
    li   x1, 0x12345678
    li   x2, 0x1f
    srl  x3, x1, x2
    CHECK x3, 0x0, 291
    li   x1, 0x12345678
    li   x2, 0x20
    srl  x3, x1, x2
    CHECK x3, 0x12345678, 292
    li   x1, 0x12345678
    li   x2, 0xffffffff
    srl  x3, x1, x2
    CHECK x3, 0x0, 293
    li   x1, 0x12345678
    li   x2, 0x80000000
    srl  x3, x1, x2
    CHECK x3, 0x12345678, 294
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    srl  x3, x1, x2
    CHECK x3, 0x0, 295
    li   x1, 0x0
    li   x2, 0x0
    sra  x3, x1, x2
    CHECK x3, 0x0, 296
    li   x1, 0x0
    li   x2, 0x1
    sra  x3, x1, x2
    CHECK x3, 0x0, 297
    li   x1, 0x0
    li   x2, 0x1f
    sra  x3, x1, x2
    CHECK x3, 0x0, 298
    li   x1, 0x0
    li   x2, 0x20
    sra  x3, x1, x2
    CHECK x3, 0x0, 299
    li   x1, 0x0
    li   x2, 0xffffffff
    sra  x3, x1, x2
    CHECK x3, 0x0, 300
    li   x1, 0x0
    li   x2, 0x80000000
    sra  x3, x1, x2
    CHECK x3, 0x0, 301
    li   x1, 0x0
    li   x2, 0x7fffffff
    sra  x3, x1, x2
    CHECK x3, 0x0, 302
    li   x1, 0x1
    li   x2, 0x0
    sra  x3, x1, x2
    CHECK x3, 0x1, 303
    li   x1, 0x1
    li   x2, 0x1
    sra  x3, x1, x2
    CHECK x3, 0x0, 304
    li   x1, 0x1
    li   x2, 0x1f
    sra  x3, x1, x2
    CHECK x3, 0x0, 305
    li   x1, 0x1
    li   x2, 0x20
    sra  x3, x1, x2
    CHECK x3, 0x1, 306
    li   x1, 0x1
    li   x2, 0xffffffff
    sra  x3, x1, x2
    CHECK x3, 0x0, 307
    li   x1, 0x1
    li   x2, 0x80000000
    sra  x3, x1, x2
    CHECK x3, 0x1, 308
    li   x1, 0x1
    li   x2, 0x7fffffff
    sra  x3, x1, x2
    CHECK x3, 0x0, 309
    li   x1, 0xffffffff
    li   x2, 0x0
    sra  x3, x1, x2
    CHECK x3, 0xffffffff, 310
    li   x1, 0xffffffff
    li   x2, 0x1
    sra  x3, x1, x2
    CHECK x3, 0xffffffff, 311
    li   x1, 0xffffffff
    li   x2, 0x1f
    sra  x3, x1, x2
    CHECK x3, 0xffffffff, 312
    li   x1, 0xffffffff
    li   x2, 0x20
    sra  x3, x1, x2
    CHECK x3, 0xffffffff, 313
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    sra  x3, x1, x2
    CHECK x3, 0xffffffff, 314
    li   x1, 0xffffffff
    li   x2, 0x80000000
    sra  x3, x1, x2
    CHECK x3, 0xffffffff, 315
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    sra  x3, x1, x2
    CHECK x3, 0xffffffff, 316
    li   x1, 0x7fffffff
    li   x2, 0x0
    sra  x3, x1, x2
    CHECK x3, 0x7fffffff, 317
    li   x1, 0x7fffffff
    li   x2, 0x1
    sra  x3, x1, x2
    CHECK x3, 0x3fffffff, 318
    li   x1, 0x7fffffff
    li   x2, 0x1f
    sra  x3, x1, x2
    CHECK x3, 0x0, 319
    li   x1, 0x7fffffff
    li   x2, 0x20
    sra  x3, x1, x2
    CHECK x3, 0x7fffffff, 320
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    sra  x3, x1, x2
    CHECK x3, 0x0, 321
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    sra  x3, x1, x2
    CHECK x3, 0x7fffffff, 322
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    sra  x3, x1, x2
    CHECK x3, 0x0, 323
    li   x1, 0x80000000
    li   x2, 0x0
    sra  x3, x1, x2
    CHECK x3, 0x80000000, 324
    li   x1, 0x80000000
    li   x2, 0x1
    sra  x3, x1, x2
    CHECK x3, 0xc0000000, 325
    li   x1, 0x80000000
    li   x2, 0x1f
    sra  x3, x1, x2
    CHECK x3, 0xffffffff, 326
    li   x1, 0x80000000
    li   x2, 0x20
    sra  x3, x1, x2
    CHECK x3, 0x80000000, 327
    li   x1, 0x80000000
    li   x2, 0xffffffff
    sra  x3, x1, x2
    CHECK x3, 0xffffffff, 328
    li   x1, 0x80000000
    li   x2, 0x80000000
    sra  x3, x1, x2
    CHECK x3, 0x80000000, 329
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    sra  x3, x1, x2
    CHECK x3, 0xffffffff, 330
    li   x1, 0x12345678
    li   x2, 0x0
    sra  x3, x1, x2
    CHECK x3, 0x12345678, 331
    li   x1, 0x12345678
    li   x2, 0x1
    sra  x3, x1, x2
    CHECK x3, 0x91a2b3c, 332
    li   x1, 0x12345678
    li   x2, 0x1f
    sra  x3, x1, x2
    CHECK x3, 0x0, 333
    li   x1, 0x12345678
    li   x2, 0x20
    sra  x3, x1, x2
    CHECK x3, 0x12345678, 334
    li   x1, 0x12345678
    li   x2, 0xffffffff
    sra  x3, x1, x2
    CHECK x3, 0x0, 335
    li   x1, 0x12345678
    li   x2, 0x80000000
    sra  x3, x1, x2
    CHECK x3, 0x12345678, 336
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    sra  x3, x1, x2
    CHECK x3, 0x0, 337
    li   x1, 0x0
    li   x2, 0x0
    slt  x3, x1, x2
    CHECK x3, 0x0, 338
    li   x1, 0x0
    li   x2, 0x1
    slt  x3, x1, x2
    CHECK x3, 0x1, 339
    li   x1, 0x0
    li   x2, 0x1f
    slt  x3, x1, x2
    CHECK x3, 0x1, 340
    li   x1, 0x0
    li   x2, 0x20
    slt  x3, x1, x2
    CHECK x3, 0x1, 341
    li   x1, 0x0
    li   x2, 0xffffffff
    slt  x3, x1, x2
    CHECK x3, 0x0, 342
    li   x1, 0x0
    li   x2, 0x80000000
    slt  x3, x1, x2
    CHECK x3, 0x0, 343
    li   x1, 0x0
    li   x2, 0x7fffffff
    slt  x3, x1, x2
    CHECK x3, 0x1, 344
    li   x1, 0x1
    li   x2, 0x0
    slt  x3, x1, x2
    CHECK x3, 0x0, 345
    li   x1, 0x1
    li   x2, 0x1
    slt  x3, x1, x2
    CHECK x3, 0x0, 346
    li   x1, 0x1
    li   x2, 0x1f
    slt  x3, x1, x2
    CHECK x3, 0x1, 347
    li   x1, 0x1
    li   x2, 0x20
    slt  x3, x1, x2
    CHECK x3, 0x1, 348
    li   x1, 0x1
    li   x2, 0xffffffff
    slt  x3, x1, x2
    CHECK x3, 0x0, 349
    li   x1, 0x1
    li   x2, 0x80000000
    slt  x3, x1, x2
    CHECK x3, 0x0, 350
    li   x1, 0x1
    li   x2, 0x7fffffff
    slt  x3, x1, x2
    CHECK x3, 0x1, 351
    li   x1, 0xffffffff
    li   x2, 0x0
    slt  x3, x1, x2
    CHECK x3, 0x1, 352
    li   x1, 0xffffffff
    li   x2, 0x1
    slt  x3, x1, x2
    CHECK x3, 0x1, 353
    li   x1, 0xffffffff
    li   x2, 0x1f
    slt  x3, x1, x2
    CHECK x3, 0x1, 354
    li   x1, 0xffffffff
    li   x2, 0x20
    slt  x3, x1, x2
    CHECK x3, 0x1, 355
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    slt  x3, x1, x2
    CHECK x3, 0x0, 356
    li   x1, 0xffffffff
    li   x2, 0x80000000
    slt  x3, x1, x2
    CHECK x3, 0x0, 357
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    slt  x3, x1, x2
    CHECK x3, 0x1, 358
    li   x1, 0x7fffffff
    li   x2, 0x0
    slt  x3, x1, x2
    CHECK x3, 0x0, 359
    li   x1, 0x7fffffff
    li   x2, 0x1
    slt  x3, x1, x2
    CHECK x3, 0x0, 360
    li   x1, 0x7fffffff
    li   x2, 0x1f
    slt  x3, x1, x2
    CHECK x3, 0x0, 361
    li   x1, 0x7fffffff
    li   x2, 0x20
    slt  x3, x1, x2
    CHECK x3, 0x0, 362
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    slt  x3, x1, x2
    CHECK x3, 0x0, 363
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    slt  x3, x1, x2
    CHECK x3, 0x0, 364
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    slt  x3, x1, x2
    CHECK x3, 0x0, 365
    li   x1, 0x80000000
    li   x2, 0x0
    slt  x3, x1, x2
    CHECK x3, 0x1, 366
    li   x1, 0x80000000
    li   x2, 0x1
    slt  x3, x1, x2
    CHECK x3, 0x1, 367
    li   x1, 0x80000000
    li   x2, 0x1f
    slt  x3, x1, x2
    CHECK x3, 0x1, 368
    li   x1, 0x80000000
    li   x2, 0x20
    slt  x3, x1, x2
    CHECK x3, 0x1, 369
    li   x1, 0x80000000
    li   x2, 0xffffffff
    slt  x3, x1, x2
    CHECK x3, 0x1, 370
    li   x1, 0x80000000
    li   x2, 0x80000000
    slt  x3, x1, x2
    CHECK x3, 0x0, 371
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    slt  x3, x1, x2
    CHECK x3, 0x1, 372
    li   x1, 0x12345678
    li   x2, 0x0
    slt  x3, x1, x2
    CHECK x3, 0x0, 373
    li   x1, 0x12345678
    li   x2, 0x1
    slt  x3, x1, x2
    CHECK x3, 0x0, 374
    li   x1, 0x12345678
    li   x2, 0x1f
    slt  x3, x1, x2
    CHECK x3, 0x0, 375
    li   x1, 0x12345678
    li   x2, 0x20
    slt  x3, x1, x2
    CHECK x3, 0x0, 376
    li   x1, 0x12345678
    li   x2, 0xffffffff
    slt  x3, x1, x2
    CHECK x3, 0x0, 377
    li   x1, 0x12345678
    li   x2, 0x80000000
    slt  x3, x1, x2
    CHECK x3, 0x0, 378
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    slt  x3, x1, x2
    CHECK x3, 0x1, 379
    li   x1, 0x0
    li   x2, 0x0
    sltu x3, x1, x2
    CHECK x3, 0x0, 380
    li   x1, 0x0
    li   x2, 0x1
    sltu x3, x1, x2
    CHECK x3, 0x1, 381
    li   x1, 0x0
    li   x2, 0x1f
    sltu x3, x1, x2
    CHECK x3, 0x1, 382
    li   x1, 0x0
    li   x2, 0x20
    sltu x3, x1, x2
    CHECK x3, 0x1, 383
    li   x1, 0x0
    li   x2, 0xffffffff
    sltu x3, x1, x2
    CHECK x3, 0x1, 384
    li   x1, 0x0
    li   x2, 0x80000000
    sltu x3, x1, x2
    CHECK x3, 0x1, 385
    li   x1, 0x0
    li   x2, 0x7fffffff
    sltu x3, x1, x2
    CHECK x3, 0x1, 386
    li   x1, 0x1
    li   x2, 0x0
    sltu x3, x1, x2
    CHECK x3, 0x0, 387
    li   x1, 0x1
    li   x2, 0x1
    sltu x3, x1, x2
    CHECK x3, 0x0, 388
    li   x1, 0x1
    li   x2, 0x1f
    sltu x3, x1, x2
    CHECK x3, 0x1, 389
    li   x1, 0x1
    li   x2, 0x20
    sltu x3, x1, x2
    CHECK x3, 0x1, 390
    li   x1, 0x1
    li   x2, 0xffffffff
    sltu x3, x1, x2
    CHECK x3, 0x1, 391
    li   x1, 0x1
    li   x2, 0x80000000
    sltu x3, x1, x2
    CHECK x3, 0x1, 392
    li   x1, 0x1
    li   x2, 0x7fffffff
    sltu x3, x1, x2
    CHECK x3, 0x1, 393
    li   x1, 0xffffffff
    li   x2, 0x0
    sltu x3, x1, x2
    CHECK x3, 0x0, 394
    li   x1, 0xffffffff
    li   x2, 0x1
    sltu x3, x1, x2
    CHECK x3, 0x0, 395
    li   x1, 0xffffffff
    li   x2, 0x1f
    sltu x3, x1, x2
    CHECK x3, 0x0, 396
    li   x1, 0xffffffff
    li   x2, 0x20
    sltu x3, x1, x2
    CHECK x3, 0x0, 397
    li   x1, 0xffffffff
    li   x2, 0xffffffff
    sltu x3, x1, x2
    CHECK x3, 0x0, 398
    li   x1, 0xffffffff
    li   x2, 0x80000000
    sltu x3, x1, x2
    CHECK x3, 0x0, 399
    li   x1, 0xffffffff
    li   x2, 0x7fffffff
    sltu x3, x1, x2
    CHECK x3, 0x0, 400
    li   x1, 0x7fffffff
    li   x2, 0x0
    sltu x3, x1, x2
    CHECK x3, 0x0, 401
    li   x1, 0x7fffffff
    li   x2, 0x1
    sltu x3, x1, x2
    CHECK x3, 0x0, 402
    li   x1, 0x7fffffff
    li   x2, 0x1f
    sltu x3, x1, x2
    CHECK x3, 0x0, 403
    li   x1, 0x7fffffff
    li   x2, 0x20
    sltu x3, x1, x2
    CHECK x3, 0x0, 404
    li   x1, 0x7fffffff
    li   x2, 0xffffffff
    sltu x3, x1, x2
    CHECK x3, 0x1, 405
    li   x1, 0x7fffffff
    li   x2, 0x80000000
    sltu x3, x1, x2
    CHECK x3, 0x1, 406
    li   x1, 0x7fffffff
    li   x2, 0x7fffffff
    sltu x3, x1, x2
    CHECK x3, 0x0, 407
    li   x1, 0x80000000
    li   x2, 0x0
    sltu x3, x1, x2
    CHECK x3, 0x0, 408
    li   x1, 0x80000000
    li   x2, 0x1
    sltu x3, x1, x2
    CHECK x3, 0x0, 409
    li   x1, 0x80000000
    li   x2, 0x1f
    sltu x3, x1, x2
    CHECK x3, 0x0, 410
    li   x1, 0x80000000
    li   x2, 0x20
    sltu x3, x1, x2
    CHECK x3, 0x0, 411
    li   x1, 0x80000000
    li   x2, 0xffffffff
    sltu x3, x1, x2
    CHECK x3, 0x1, 412
    li   x1, 0x80000000
    li   x2, 0x80000000
    sltu x3, x1, x2
    CHECK x3, 0x0, 413
    li   x1, 0x80000000
    li   x2, 0x7fffffff
    sltu x3, x1, x2
    CHECK x3, 0x0, 414
    li   x1, 0x12345678
    li   x2, 0x0
    sltu x3, x1, x2
    CHECK x3, 0x0, 415
    li   x1, 0x12345678
    li   x2, 0x1
    sltu x3, x1, x2
    CHECK x3, 0x0, 416
    li   x1, 0x12345678
    li   x2, 0x1f
    sltu x3, x1, x2
    CHECK x3, 0x0, 417
    li   x1, 0x12345678
    li   x2, 0x20
    sltu x3, x1, x2
    CHECK x3, 0x0, 418
    li   x1, 0x12345678
    li   x2, 0xffffffff
    sltu x3, x1, x2
    CHECK x3, 0x1, 419
    li   x1, 0x12345678
    li   x2, 0x80000000
    sltu x3, x1, x2
    CHECK x3, 0x1, 420
    li   x1, 0x12345678
    li   x2, 0x7fffffff
    sltu x3, x1, x2
    CHECK x3, 0x1, 421
    li   x1, 0x0
    addi x3, x1, 0
    CHECK x3, 0x0, 422
    li   x1, 0x0
    addi x3, x1, 1
    CHECK x3, 0x1, 423
    li   x1, 0x0
    addi x3, x1, -1
    CHECK x3, 0xffffffff, 424
    li   x1, 0x0
    addi x3, x1, 2047
    CHECK x3, 0x7ff, 425
    li   x1, 0x0
    addi x3, x1, -2048
    CHECK x3, 0xfffff800, 426
    li   x1, 0x0
    addi x3, x1, 1024
    CHECK x3, 0x400, 427
    li   x1, 0x0
    addi x3, x1, -8
    CHECK x3, 0xfffffff8, 428
    li   x1, 0x1
    addi x3, x1, 0
    CHECK x3, 0x1, 429
    li   x1, 0x1
    addi x3, x1, 1
    CHECK x3, 0x2, 430
    li   x1, 0x1
    addi x3, x1, -1
    CHECK x3, 0x0, 431
    li   x1, 0x1
    addi x3, x1, 2047
    CHECK x3, 0x800, 432
    li   x1, 0x1
    addi x3, x1, -2048
    CHECK x3, 0xfffff801, 433
    li   x1, 0x1
    addi x3, x1, 1024
    CHECK x3, 0x401, 434
    li   x1, 0x1
    addi x3, x1, -8
    CHECK x3, 0xfffffff9, 435
    li   x1, 0xffffffff
    addi x3, x1, 0
    CHECK x3, 0xffffffff, 436
    li   x1, 0xffffffff
    addi x3, x1, 1
    CHECK x3, 0x0, 437
    li   x1, 0xffffffff
    addi x3, x1, -1
    CHECK x3, 0xfffffffe, 438
    li   x1, 0xffffffff
    addi x3, x1, 2047
    CHECK x3, 0x7fe, 439
    li   x1, 0xffffffff
    addi x3, x1, -2048
    CHECK x3, 0xfffff7ff, 440
    li   x1, 0xffffffff
    addi x3, x1, 1024
    CHECK x3, 0x3ff, 441
    li   x1, 0xffffffff
    addi x3, x1, -8
    CHECK x3, 0xfffffff7, 442
    li   x1, 0x7fffffff
    addi x3, x1, 0
    CHECK x3, 0x7fffffff, 443
    li   x1, 0x7fffffff
    addi x3, x1, 1
    CHECK x3, 0x80000000, 444
    li   x1, 0x7fffffff
    addi x3, x1, -1
    CHECK x3, 0x7ffffffe, 445
    li   x1, 0x7fffffff
    addi x3, x1, 2047
    CHECK x3, 0x800007fe, 446
    li   x1, 0x7fffffff
    addi x3, x1, -2048
    CHECK x3, 0x7ffff7ff, 447
    li   x1, 0x7fffffff
    addi x3, x1, 1024
    CHECK x3, 0x800003ff, 448
    li   x1, 0x7fffffff
    addi x3, x1, -8
    CHECK x3, 0x7ffffff7, 449
    li   x1, 0x80000000
    addi x3, x1, 0
    CHECK x3, 0x80000000, 450
    li   x1, 0x80000000
    addi x3, x1, 1
    CHECK x3, 0x80000001, 451
    li   x1, 0x80000000
    addi x3, x1, -1
    CHECK x3, 0x7fffffff, 452
    li   x1, 0x80000000
    addi x3, x1, 2047
    CHECK x3, 0x800007ff, 453
    li   x1, 0x80000000
    addi x3, x1, -2048
    CHECK x3, 0x7ffff800, 454
    li   x1, 0x80000000
    addi x3, x1, 1024
    CHECK x3, 0x80000400, 455
    li   x1, 0x80000000
    addi x3, x1, -8
    CHECK x3, 0x7ffffff8, 456
    li   x1, 0x12345678
    addi x3, x1, 0
    CHECK x3, 0x12345678, 457
    li   x1, 0x12345678
    addi x3, x1, 1
    CHECK x3, 0x12345679, 458
    li   x1, 0x12345678
    addi x3, x1, -1
    CHECK x3, 0x12345677, 459
    li   x1, 0x12345678
    addi x3, x1, 2047
    CHECK x3, 0x12345e77, 460
    li   x1, 0x12345678
    addi x3, x1, -2048
    CHECK x3, 0x12344e78, 461
    li   x1, 0x12345678
    addi x3, x1, 1024
    CHECK x3, 0x12345a78, 462
    li   x1, 0x12345678
    addi x3, x1, -8
    CHECK x3, 0x12345670, 463
    li   x1, 0x0
    andi x3, x1, 0
    CHECK x3, 0x0, 464
    li   x1, 0x0
    andi x3, x1, 1
    CHECK x3, 0x0, 465
    li   x1, 0x0
    andi x3, x1, -1
    CHECK x3, 0x0, 466
    li   x1, 0x0
    andi x3, x1, 2047
    CHECK x3, 0x0, 467
    li   x1, 0x0
    andi x3, x1, -2048
    CHECK x3, 0x0, 468
    li   x1, 0x0
    andi x3, x1, 1024
    CHECK x3, 0x0, 469
    li   x1, 0x0
    andi x3, x1, -8
    CHECK x3, 0x0, 470
    li   x1, 0x1
    andi x3, x1, 0
    CHECK x3, 0x0, 471
    li   x1, 0x1
    andi x3, x1, 1
    CHECK x3, 0x1, 472
    li   x1, 0x1
    andi x3, x1, -1
    CHECK x3, 0x1, 473
    li   x1, 0x1
    andi x3, x1, 2047
    CHECK x3, 0x1, 474
    li   x1, 0x1
    andi x3, x1, -2048
    CHECK x3, 0x0, 475
    li   x1, 0x1
    andi x3, x1, 1024
    CHECK x3, 0x0, 476
    li   x1, 0x1
    andi x3, x1, -8
    CHECK x3, 0x0, 477
    li   x1, 0xffffffff
    andi x3, x1, 0
    CHECK x3, 0x0, 478
    li   x1, 0xffffffff
    andi x3, x1, 1
    CHECK x3, 0x1, 479
    li   x1, 0xffffffff
    andi x3, x1, -1
    CHECK x3, 0xffffffff, 480
    li   x1, 0xffffffff
    andi x3, x1, 2047
    CHECK x3, 0x7ff, 481
    li   x1, 0xffffffff
    andi x3, x1, -2048
    CHECK x3, 0xfffff800, 482
    li   x1, 0xffffffff
    andi x3, x1, 1024
    CHECK x3, 0x400, 483
    li   x1, 0xffffffff
    andi x3, x1, -8
    CHECK x3, 0xfffffff8, 484
    li   x1, 0x7fffffff
    andi x3, x1, 0
    CHECK x3, 0x0, 485
    li   x1, 0x7fffffff
    andi x3, x1, 1
    CHECK x3, 0x1, 486
    li   x1, 0x7fffffff
    andi x3, x1, -1
    CHECK x3, 0x7fffffff, 487
    li   x1, 0x7fffffff
    andi x3, x1, 2047
    CHECK x3, 0x7ff, 488
    li   x1, 0x7fffffff
    andi x3, x1, -2048
    CHECK x3, 0x7ffff800, 489
    li   x1, 0x7fffffff
    andi x3, x1, 1024
    CHECK x3, 0x400, 490
    li   x1, 0x7fffffff
    andi x3, x1, -8
    CHECK x3, 0x7ffffff8, 491
    li   x1, 0x80000000
    andi x3, x1, 0
    CHECK x3, 0x0, 492
    li   x1, 0x80000000
    andi x3, x1, 1
    CHECK x3, 0x0, 493
    li   x1, 0x80000000
    andi x3, x1, -1
    CHECK x3, 0x80000000, 494
    li   x1, 0x80000000
    andi x3, x1, 2047
    CHECK x3, 0x0, 495
    li   x1, 0x80000000
    andi x3, x1, -2048
    CHECK x3, 0x80000000, 496
    li   x1, 0x80000000
    andi x3, x1, 1024
    CHECK x3, 0x0, 497
    li   x1, 0x80000000
    andi x3, x1, -8
    CHECK x3, 0x80000000, 498
    li   x1, 0x12345678
    andi x3, x1, 0
    CHECK x3, 0x0, 499
    li   x1, 0x12345678
    andi x3, x1, 1
    CHECK x3, 0x0, 500
    li   x1, 0x12345678
    andi x3, x1, -1
    CHECK x3, 0x12345678, 501
    li   x1, 0x12345678
    andi x3, x1, 2047
    CHECK x3, 0x678, 502
    li   x1, 0x12345678
    andi x3, x1, -2048
    CHECK x3, 0x12345000, 503
    li   x1, 0x12345678
    andi x3, x1, 1024
    CHECK x3, 0x400, 504
    li   x1, 0x12345678
    andi x3, x1, -8
    CHECK x3, 0x12345678, 505
    li   x1, 0x0
    ori  x3, x1, 0
    CHECK x3, 0x0, 506
    li   x1, 0x0
    ori  x3, x1, 1
    CHECK x3, 0x1, 507
    li   x1, 0x0
    ori  x3, x1, -1
    CHECK x3, 0xffffffff, 508
    li   x1, 0x0
    ori  x3, x1, 2047
    CHECK x3, 0x7ff, 509
    li   x1, 0x0
    ori  x3, x1, -2048
    CHECK x3, 0xfffff800, 510
    li   x1, 0x0
    ori  x3, x1, 1024
    CHECK x3, 0x400, 511
    li   x1, 0x0
    ori  x3, x1, -8
    CHECK x3, 0xfffffff8, 512
    li   x1, 0x1
    ori  x3, x1, 0
    CHECK x3, 0x1, 513
    li   x1, 0x1
    ori  x3, x1, 1
    CHECK x3, 0x1, 514
    li   x1, 0x1
    ori  x3, x1, -1
    CHECK x3, 0xffffffff, 515
    li   x1, 0x1
    ori  x3, x1, 2047
    CHECK x3, 0x7ff, 516
    li   x1, 0x1
    ori  x3, x1, -2048
    CHECK x3, 0xfffff801, 517
    li   x1, 0x1
    ori  x3, x1, 1024
    CHECK x3, 0x401, 518
    li   x1, 0x1
    ori  x3, x1, -8
    CHECK x3, 0xfffffff9, 519
    li   x1, 0xffffffff
    ori  x3, x1, 0
    CHECK x3, 0xffffffff, 520
    li   x1, 0xffffffff
    ori  x3, x1, 1
    CHECK x3, 0xffffffff, 521
    li   x1, 0xffffffff
    ori  x3, x1, -1
    CHECK x3, 0xffffffff, 522
    li   x1, 0xffffffff
    ori  x3, x1, 2047
    CHECK x3, 0xffffffff, 523
    li   x1, 0xffffffff
    ori  x3, x1, -2048
    CHECK x3, 0xffffffff, 524
    li   x1, 0xffffffff
    ori  x3, x1, 1024
    CHECK x3, 0xffffffff, 525
    li   x1, 0xffffffff
    ori  x3, x1, -8
    CHECK x3, 0xffffffff, 526
    li   x1, 0x7fffffff
    ori  x3, x1, 0
    CHECK x3, 0x7fffffff, 527
    li   x1, 0x7fffffff
    ori  x3, x1, 1
    CHECK x3, 0x7fffffff, 528
    li   x1, 0x7fffffff
    ori  x3, x1, -1
    CHECK x3, 0xffffffff, 529
    li   x1, 0x7fffffff
    ori  x3, x1, 2047
    CHECK x3, 0x7fffffff, 530
    li   x1, 0x7fffffff
    ori  x3, x1, -2048
    CHECK x3, 0xffffffff, 531
    li   x1, 0x7fffffff
    ori  x3, x1, 1024
    CHECK x3, 0x7fffffff, 532
    li   x1, 0x7fffffff
    ori  x3, x1, -8
    CHECK x3, 0xffffffff, 533
    li   x1, 0x80000000
    ori  x3, x1, 0
    CHECK x3, 0x80000000, 534
    li   x1, 0x80000000
    ori  x3, x1, 1
    CHECK x3, 0x80000001, 535
    li   x1, 0x80000000
    ori  x3, x1, -1
    CHECK x3, 0xffffffff, 536
    li   x1, 0x80000000
    ori  x3, x1, 2047
    CHECK x3, 0x800007ff, 537
    li   x1, 0x80000000
    ori  x3, x1, -2048
    CHECK x3, 0xfffff800, 538
    li   x1, 0x80000000
    ori  x3, x1, 1024
    CHECK x3, 0x80000400, 539
    li   x1, 0x80000000
    ori  x3, x1, -8
    CHECK x3, 0xfffffff8, 540
    li   x1, 0x12345678
    ori  x3, x1, 0
    CHECK x3, 0x12345678, 541
    li   x1, 0x12345678
    ori  x3, x1, 1
    CHECK x3, 0x12345679, 542
    li   x1, 0x12345678
    ori  x3, x1, -1
    CHECK x3, 0xffffffff, 543
    li   x1, 0x12345678
    ori  x3, x1, 2047
    CHECK x3, 0x123457ff, 544
    li   x1, 0x12345678
    ori  x3, x1, -2048
    CHECK x3, 0xfffffe78, 545
    li   x1, 0x12345678
    ori  x3, x1, 1024
    CHECK x3, 0x12345678, 546
    li   x1, 0x12345678
    ori  x3, x1, -8
    CHECK x3, 0xfffffff8, 547
    li   x1, 0x0
    xori x3, x1, 0
    CHECK x3, 0x0, 548
    li   x1, 0x0
    xori x3, x1, 1
    CHECK x3, 0x1, 549
    li   x1, 0x0
    xori x3, x1, -1
    CHECK x3, 0xffffffff, 550
    li   x1, 0x0
    xori x3, x1, 2047
    CHECK x3, 0x7ff, 551
    li   x1, 0x0
    xori x3, x1, -2048
    CHECK x3, 0xfffff800, 552
    li   x1, 0x0
    xori x3, x1, 1024
    CHECK x3, 0x400, 553
    li   x1, 0x0
    xori x3, x1, -8
    CHECK x3, 0xfffffff8, 554
    li   x1, 0x1
    xori x3, x1, 0
    CHECK x3, 0x1, 555
    li   x1, 0x1
    xori x3, x1, 1
    CHECK x3, 0x0, 556
    li   x1, 0x1
    xori x3, x1, -1
    CHECK x3, 0xfffffffe, 557
    li   x1, 0x1
    xori x3, x1, 2047
    CHECK x3, 0x7fe, 558
    li   x1, 0x1
    xori x3, x1, -2048
    CHECK x3, 0xfffff801, 559
    li   x1, 0x1
    xori x3, x1, 1024
    CHECK x3, 0x401, 560
    li   x1, 0x1
    xori x3, x1, -8
    CHECK x3, 0xfffffff9, 561
    li   x1, 0xffffffff
    xori x3, x1, 0
    CHECK x3, 0xffffffff, 562
    li   x1, 0xffffffff
    xori x3, x1, 1
    CHECK x3, 0xfffffffe, 563
    li   x1, 0xffffffff
    xori x3, x1, -1
    CHECK x3, 0x0, 564
    li   x1, 0xffffffff
    xori x3, x1, 2047
    CHECK x3, 0xfffff800, 565
    li   x1, 0xffffffff
    xori x3, x1, -2048
    CHECK x3, 0x7ff, 566
    li   x1, 0xffffffff
    xori x3, x1, 1024
    CHECK x3, 0xfffffbff, 567
    li   x1, 0xffffffff
    xori x3, x1, -8
    CHECK x3, 0x7, 568
    li   x1, 0x7fffffff
    xori x3, x1, 0
    CHECK x3, 0x7fffffff, 569
    li   x1, 0x7fffffff
    xori x3, x1, 1
    CHECK x3, 0x7ffffffe, 570
    li   x1, 0x7fffffff
    xori x3, x1, -1
    CHECK x3, 0x80000000, 571
    li   x1, 0x7fffffff
    xori x3, x1, 2047
    CHECK x3, 0x7ffff800, 572
    li   x1, 0x7fffffff
    xori x3, x1, -2048
    CHECK x3, 0x800007ff, 573
    li   x1, 0x7fffffff
    xori x3, x1, 1024
    CHECK x3, 0x7ffffbff, 574
    li   x1, 0x7fffffff
    xori x3, x1, -8
    CHECK x3, 0x80000007, 575
    li   x1, 0x80000000
    xori x3, x1, 0
    CHECK x3, 0x80000000, 576
    li   x1, 0x80000000
    xori x3, x1, 1
    CHECK x3, 0x80000001, 577
    li   x1, 0x80000000
    xori x3, x1, -1
    CHECK x3, 0x7fffffff, 578
    li   x1, 0x80000000
    xori x3, x1, 2047
    CHECK x3, 0x800007ff, 579
    li   x1, 0x80000000
    xori x3, x1, -2048
    CHECK x3, 0x7ffff800, 580
    li   x1, 0x80000000
    xori x3, x1, 1024
    CHECK x3, 0x80000400, 581
    li   x1, 0x80000000
    xori x3, x1, -8
    CHECK x3, 0x7ffffff8, 582
    li   x1, 0x12345678
    xori x3, x1, 0
    CHECK x3, 0x12345678, 583
    li   x1, 0x12345678
    xori x3, x1, 1
    CHECK x3, 0x12345679, 584
    li   x1, 0x12345678
    xori x3, x1, -1
    CHECK x3, 0xedcba987, 585
    li   x1, 0x12345678
    xori x3, x1, 2047
    CHECK x3, 0x12345187, 586
    li   x1, 0x12345678
    xori x3, x1, -2048
    CHECK x3, 0xedcbae78, 587
    li   x1, 0x12345678
    xori x3, x1, 1024
    CHECK x3, 0x12345278, 588
    li   x1, 0x12345678
    xori x3, x1, -8
    CHECK x3, 0xedcba980, 589
    li   x1, 0x0
    slti x3, x1, 0
    CHECK x3, 0x0, 590
    li   x1, 0x0
    slti x3, x1, 1
    CHECK x3, 0x1, 591
    li   x1, 0x0
    slti x3, x1, -1
    CHECK x3, 0x0, 592
    li   x1, 0x0
    slti x3, x1, 2047
    CHECK x3, 0x1, 593
    li   x1, 0x0
    slti x3, x1, -2048
    CHECK x3, 0x0, 594
    li   x1, 0x0
    slti x3, x1, 1024
    CHECK x3, 0x1, 595
    li   x1, 0x0
    slti x3, x1, -8
    CHECK x3, 0x0, 596
    li   x1, 0x1
    slti x3, x1, 0
    CHECK x3, 0x0, 597
    li   x1, 0x1
    slti x3, x1, 1
    CHECK x3, 0x0, 598
    li   x1, 0x1
    slti x3, x1, -1
    CHECK x3, 0x0, 599
    li   x1, 0x1
    slti x3, x1, 2047
    CHECK x3, 0x1, 600
    li   x1, 0x1
    slti x3, x1, -2048
    CHECK x3, 0x0, 601
    li   x1, 0x1
    slti x3, x1, 1024
    CHECK x3, 0x1, 602
    li   x1, 0x1
    slti x3, x1, -8
    CHECK x3, 0x0, 603
    li   x1, 0xffffffff
    slti x3, x1, 0
    CHECK x3, 0x1, 604
    li   x1, 0xffffffff
    slti x3, x1, 1
    CHECK x3, 0x1, 605
    li   x1, 0xffffffff
    slti x3, x1, -1
    CHECK x3, 0x0, 606
    li   x1, 0xffffffff
    slti x3, x1, 2047
    CHECK x3, 0x1, 607
    li   x1, 0xffffffff
    slti x3, x1, -2048
    CHECK x3, 0x0, 608
    li   x1, 0xffffffff
    slti x3, x1, 1024
    CHECK x3, 0x1, 609
    li   x1, 0xffffffff
    slti x3, x1, -8
    CHECK x3, 0x0, 610
    li   x1, 0x7fffffff
    slti x3, x1, 0
    CHECK x3, 0x0, 611
    li   x1, 0x7fffffff
    slti x3, x1, 1
    CHECK x3, 0x0, 612
    li   x1, 0x7fffffff
    slti x3, x1, -1
    CHECK x3, 0x0, 613
    li   x1, 0x7fffffff
    slti x3, x1, 2047
    CHECK x3, 0x0, 614
    li   x1, 0x7fffffff
    slti x3, x1, -2048
    CHECK x3, 0x0, 615
    li   x1, 0x7fffffff
    slti x3, x1, 1024
    CHECK x3, 0x0, 616
    li   x1, 0x7fffffff
    slti x3, x1, -8
    CHECK x3, 0x0, 617
    li   x1, 0x80000000
    slti x3, x1, 0
    CHECK x3, 0x1, 618
    li   x1, 0x80000000
    slti x3, x1, 1
    CHECK x3, 0x1, 619
    li   x1, 0x80000000
    slti x3, x1, -1
    CHECK x3, 0x1, 620
    li   x1, 0x80000000
    slti x3, x1, 2047
    CHECK x3, 0x1, 621
    li   x1, 0x80000000
    slti x3, x1, -2048
    CHECK x3, 0x1, 622
    li   x1, 0x80000000
    slti x3, x1, 1024
    CHECK x3, 0x1, 623
    li   x1, 0x80000000
    slti x3, x1, -8
    CHECK x3, 0x1, 624
    li   x1, 0x12345678
    slti x3, x1, 0
    CHECK x3, 0x0, 625
    li   x1, 0x12345678
    slti x3, x1, 1
    CHECK x3, 0x0, 626
    li   x1, 0x12345678
    slti x3, x1, -1
    CHECK x3, 0x0, 627
    li   x1, 0x12345678
    slti x3, x1, 2047
    CHECK x3, 0x0, 628
    li   x1, 0x12345678
    slti x3, x1, -2048
    CHECK x3, 0x0, 629
    li   x1, 0x12345678
    slti x3, x1, 1024
    CHECK x3, 0x0, 630
    li   x1, 0x12345678
    slti x3, x1, -8
    CHECK x3, 0x0, 631
    li   x1, 0x0
    sltiu x3, x1, 0
    CHECK x3, 0x0, 632
    li   x1, 0x0
    sltiu x3, x1, 1
    CHECK x3, 0x1, 633
    li   x1, 0x0
    sltiu x3, x1, -1
    CHECK x3, 0x1, 634
    li   x1, 0x0
    sltiu x3, x1, 2047
    CHECK x3, 0x1, 635
    li   x1, 0x0
    sltiu x3, x1, -2048
    CHECK x3, 0x1, 636
    li   x1, 0x0
    sltiu x3, x1, 1024
    CHECK x3, 0x1, 637
    li   x1, 0x0
    sltiu x3, x1, -8
    CHECK x3, 0x1, 638
    li   x1, 0x1
    sltiu x3, x1, 0
    CHECK x3, 0x0, 639
    li   x1, 0x1
    sltiu x3, x1, 1
    CHECK x3, 0x0, 640
    li   x1, 0x1
    sltiu x3, x1, -1
    CHECK x3, 0x1, 641
    li   x1, 0x1
    sltiu x3, x1, 2047
    CHECK x3, 0x1, 642
    li   x1, 0x1
    sltiu x3, x1, -2048
    CHECK x3, 0x1, 643
    li   x1, 0x1
    sltiu x3, x1, 1024
    CHECK x3, 0x1, 644
    li   x1, 0x1
    sltiu x3, x1, -8
    CHECK x3, 0x1, 645
    li   x1, 0xffffffff
    sltiu x3, x1, 0
    CHECK x3, 0x0, 646
    li   x1, 0xffffffff
    sltiu x3, x1, 1
    CHECK x3, 0x0, 647
    li   x1, 0xffffffff
    sltiu x3, x1, -1
    CHECK x3, 0x0, 648
    li   x1, 0xffffffff
    sltiu x3, x1, 2047
    CHECK x3, 0x0, 649
    li   x1, 0xffffffff
    sltiu x3, x1, -2048
    CHECK x3, 0x0, 650
    li   x1, 0xffffffff
    sltiu x3, x1, 1024
    CHECK x3, 0x0, 651
    li   x1, 0xffffffff
    sltiu x3, x1, -8
    CHECK x3, 0x0, 652
    li   x1, 0x7fffffff
    sltiu x3, x1, 0
    CHECK x3, 0x0, 653
    li   x1, 0x7fffffff
    sltiu x3, x1, 1
    CHECK x3, 0x0, 654
    li   x1, 0x7fffffff
    sltiu x3, x1, -1
    CHECK x3, 0x1, 655
    li   x1, 0x7fffffff
    sltiu x3, x1, 2047
    CHECK x3, 0x0, 656
    li   x1, 0x7fffffff
    sltiu x3, x1, -2048
    CHECK x3, 0x1, 657
    li   x1, 0x7fffffff
    sltiu x3, x1, 1024
    CHECK x3, 0x0, 658
    li   x1, 0x7fffffff
    sltiu x3, x1, -8
    CHECK x3, 0x1, 659
    li   x1, 0x80000000
    sltiu x3, x1, 0
    CHECK x3, 0x0, 660
    li   x1, 0x80000000
    sltiu x3, x1, 1
    CHECK x3, 0x0, 661
    li   x1, 0x80000000
    sltiu x3, x1, -1
    CHECK x3, 0x1, 662
    li   x1, 0x80000000
    sltiu x3, x1, 2047
    CHECK x3, 0x0, 663
    li   x1, 0x80000000
    sltiu x3, x1, -2048
    CHECK x3, 0x1, 664
    li   x1, 0x80000000
    sltiu x3, x1, 1024
    CHECK x3, 0x0, 665
    li   x1, 0x80000000
    sltiu x3, x1, -8
    CHECK x3, 0x1, 666
    li   x1, 0x12345678
    sltiu x3, x1, 0
    CHECK x3, 0x0, 667
    li   x1, 0x12345678
    sltiu x3, x1, 1
    CHECK x3, 0x0, 668
    li   x1, 0x12345678
    sltiu x3, x1, -1
    CHECK x3, 0x1, 669
    li   x1, 0x12345678
    sltiu x3, x1, 2047
    CHECK x3, 0x0, 670
    li   x1, 0x12345678
    sltiu x3, x1, -2048
    CHECK x3, 0x1, 671
    li   x1, 0x12345678
    sltiu x3, x1, 1024
    CHECK x3, 0x0, 672
    li   x1, 0x12345678
    sltiu x3, x1, -8
    CHECK x3, 0x1, 673
    li   x1, 0x0
    slli x3, x1, 0
    CHECK x3, 0x0, 674
    li   x1, 0x0
    slli x3, x1, 1
    CHECK x3, 0x0, 675
    li   x1, 0x0
    slli x3, x1, 5
    CHECK x3, 0x0, 676
    li   x1, 0x0
    slli x3, x1, 31
    CHECK x3, 0x0, 677
    li   x1, 0x1
    slli x3, x1, 0
    CHECK x3, 0x1, 678
    li   x1, 0x1
    slli x3, x1, 1
    CHECK x3, 0x2, 679
    li   x1, 0x1
    slli x3, x1, 5
    CHECK x3, 0x20, 680
    li   x1, 0x1
    slli x3, x1, 31
    CHECK x3, 0x80000000, 681
    li   x1, 0xffffffff
    slli x3, x1, 0
    CHECK x3, 0xffffffff, 682
    li   x1, 0xffffffff
    slli x3, x1, 1
    CHECK x3, 0xfffffffe, 683
    li   x1, 0xffffffff
    slli x3, x1, 5
    CHECK x3, 0xffffffe0, 684
    li   x1, 0xffffffff
    slli x3, x1, 31
    CHECK x3, 0x80000000, 685
    li   x1, 0x7fffffff
    slli x3, x1, 0
    CHECK x3, 0x7fffffff, 686
    li   x1, 0x7fffffff
    slli x3, x1, 1
    CHECK x3, 0xfffffffe, 687
    li   x1, 0x7fffffff
    slli x3, x1, 5
    CHECK x3, 0xffffffe0, 688
    li   x1, 0x7fffffff
    slli x3, x1, 31
    CHECK x3, 0x80000000, 689
    li   x1, 0x80000000
    slli x3, x1, 0
    CHECK x3, 0x80000000, 690
    li   x1, 0x80000000
    slli x3, x1, 1
    CHECK x3, 0x0, 691
    li   x1, 0x80000000
    slli x3, x1, 5
    CHECK x3, 0x0, 692
    li   x1, 0x80000000
    slli x3, x1, 31
    CHECK x3, 0x0, 693
    li   x1, 0x12345678
    slli x3, x1, 0
    CHECK x3, 0x12345678, 694
    li   x1, 0x12345678
    slli x3, x1, 1
    CHECK x3, 0x2468acf0, 695
    li   x1, 0x12345678
    slli x3, x1, 5
    CHECK x3, 0x468acf00, 696
    li   x1, 0x12345678
    slli x3, x1, 31
    CHECK x3, 0x0, 697
    li   x1, 0x0
    srli x3, x1, 0
    CHECK x3, 0x0, 698
    li   x1, 0x0
    srli x3, x1, 1
    CHECK x3, 0x0, 699
    li   x1, 0x0
    srli x3, x1, 5
    CHECK x3, 0x0, 700
    li   x1, 0x0
    srli x3, x1, 31
    CHECK x3, 0x0, 701
    li   x1, 0x1
    srli x3, x1, 0
    CHECK x3, 0x1, 702
    li   x1, 0x1
    srli x3, x1, 1
    CHECK x3, 0x0, 703
    li   x1, 0x1
    srli x3, x1, 5
    CHECK x3, 0x0, 704
    li   x1, 0x1
    srli x3, x1, 31
    CHECK x3, 0x0, 705
    li   x1, 0xffffffff
    srli x3, x1, 0
    CHECK x3, 0xffffffff, 706
    li   x1, 0xffffffff
    srli x3, x1, 1
    CHECK x3, 0x7fffffff, 707
    li   x1, 0xffffffff
    srli x3, x1, 5
    CHECK x3, 0x7ffffff, 708
    li   x1, 0xffffffff
    srli x3, x1, 31
    CHECK x3, 0x1, 709
    li   x1, 0x7fffffff
    srli x3, x1, 0
    CHECK x3, 0x7fffffff, 710
    li   x1, 0x7fffffff
    srli x3, x1, 1
    CHECK x3, 0x3fffffff, 711
    li   x1, 0x7fffffff
    srli x3, x1, 5
    CHECK x3, 0x3ffffff, 712
    li   x1, 0x7fffffff
    srli x3, x1, 31
    CHECK x3, 0x0, 713
    li   x1, 0x80000000
    srli x3, x1, 0
    CHECK x3, 0x80000000, 714
    li   x1, 0x80000000
    srli x3, x1, 1
    CHECK x3, 0x40000000, 715
    li   x1, 0x80000000
    srli x3, x1, 5
    CHECK x3, 0x4000000, 716
    li   x1, 0x80000000
    srli x3, x1, 31
    CHECK x3, 0x1, 717
    li   x1, 0x12345678
    srli x3, x1, 0
    CHECK x3, 0x12345678, 718
    li   x1, 0x12345678
    srli x3, x1, 1
    CHECK x3, 0x91a2b3c, 719
    li   x1, 0x12345678
    srli x3, x1, 5
    CHECK x3, 0x91a2b3, 720
    li   x1, 0x12345678
    srli x3, x1, 31
    CHECK x3, 0x0, 721
    li   x1, 0x0
    srai x3, x1, 0
    CHECK x3, 0x0, 722
    li   x1, 0x0
    srai x3, x1, 1
    CHECK x3, 0x0, 723
    li   x1, 0x0
    srai x3, x1, 5
    CHECK x3, 0x0, 724
    li   x1, 0x0
    srai x3, x1, 31
    CHECK x3, 0x0, 725
    li   x1, 0x1
    srai x3, x1, 0
    CHECK x3, 0x1, 726
    li   x1, 0x1
    srai x3, x1, 1
    CHECK x3, 0x0, 727
    li   x1, 0x1
    srai x3, x1, 5
    CHECK x3, 0x0, 728
    li   x1, 0x1
    srai x3, x1, 31
    CHECK x3, 0x0, 729
    li   x1, 0xffffffff
    srai x3, x1, 0
    CHECK x3, 0xffffffff, 730
    li   x1, 0xffffffff
    srai x3, x1, 1
    CHECK x3, 0xffffffff, 731
    li   x1, 0xffffffff
    srai x3, x1, 5
    CHECK x3, 0xffffffff, 732
    li   x1, 0xffffffff
    srai x3, x1, 31
    CHECK x3, 0xffffffff, 733
    li   x1, 0x7fffffff
    srai x3, x1, 0
    CHECK x3, 0x7fffffff, 734
    li   x1, 0x7fffffff
    srai x3, x1, 1
    CHECK x3, 0x3fffffff, 735
    li   x1, 0x7fffffff
    srai x3, x1, 5
    CHECK x3, 0x3ffffff, 736
    li   x1, 0x7fffffff
    srai x3, x1, 31
    CHECK x3, 0x0, 737
    li   x1, 0x80000000
    srai x3, x1, 0
    CHECK x3, 0x80000000, 738
    li   x1, 0x80000000
    srai x3, x1, 1
    CHECK x3, 0xc0000000, 739
    li   x1, 0x80000000
    srai x3, x1, 5
    CHECK x3, 0xfc000000, 740
    li   x1, 0x80000000
    srai x3, x1, 31
    CHECK x3, 0xffffffff, 741
    li   x1, 0x12345678
    srai x3, x1, 0
    CHECK x3, 0x12345678, 742
    li   x1, 0x12345678
    srai x3, x1, 1
    CHECK x3, 0x91a2b3c, 743
    li   x1, 0x12345678
    srai x3, x1, 5
    CHECK x3, 0x91a2b3, 744
    li   x1, 0x12345678
    srai x3, x1, 31
    CHECK x3, 0x0, 745
    lui  x3, 0x80000
    CHECK x3, 0x80000000, 746
    lui  x3, 0x12345
    CHECK x3, 0x12345000, 747
    addi x0, x0, 5
    CHECK x0, 0, 748
    j    test_pass
    PASS_FAIL_TAIL
