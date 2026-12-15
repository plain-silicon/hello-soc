# Register file: every register can be written and read back independently,
# and x0 stays zero. x30/x31 are used by the check macro and are not tested here.
#include "check.h"
.section .text.start
.globl _start
_start:
    li   x1, 0x1111
    li   x2, 0x1222
    li   x3, 0x1333
    li   x4, 0x1444
    li   x5, 0x1555
    li   x6, 0x1666
    li   x7, 0x1777
    li   x8, 0x1888
    li   x9, 0x1999
    li   x10, 0x1aaa
    li   x11, 0x1bbb
    li   x12, 0x1ccc
    li   x13, 0x1ddd
    li   x14, 0x1eee
    li   x15, 0x1fff
    li   x16, 0x2110
    li   x17, 0x2221
    li   x18, 0x2332
    li   x19, 0x2443
    li   x20, 0x2554
    li   x21, 0x2665
    li   x22, 0x2776
    li   x23, 0x2887
    li   x24, 0x2998
    li   x25, 0x2aa9
    li   x26, 0x2bba
    li   x27, 0x2ccb
    li   x28, 0x2ddc
    li   x29, 0x2eed
    addi x0, x0, 123
    CHECK x1, 0x1111, 2
    CHECK x2, 0x1222, 3
    CHECK x3, 0x1333, 4
    CHECK x4, 0x1444, 5
    CHECK x5, 0x1555, 6
    CHECK x6, 0x1666, 7
    CHECK x7, 0x1777, 8
    CHECK x8, 0x1888, 9
    CHECK x9, 0x1999, 10
    CHECK x10, 0x1aaa, 11
    CHECK x11, 0x1bbb, 12
    CHECK x12, 0x1ccc, 13
    CHECK x13, 0x1ddd, 14
    CHECK x14, 0x1eee, 15
    CHECK x15, 0x1fff, 16
    CHECK x16, 0x2110, 17
    CHECK x17, 0x2221, 18
    CHECK x18, 0x2332, 19
    CHECK x19, 0x2443, 20
    CHECK x20, 0x2554, 21
    CHECK x21, 0x2665, 22
    CHECK x22, 0x2776, 23
    CHECK x23, 0x2887, 24
    CHECK x24, 0x2998, 25
    CHECK x25, 0x2aa9, 26
    CHECK x26, 0x2bba, 27
    CHECK x27, 0x2ccb, 28
    CHECK x28, 0x2ddc, 29
    CHECK x29, 0x2eed, 30
    CHECK x0, 0, 31
    j    test_pass
    PASS_FAIL_TAIL
