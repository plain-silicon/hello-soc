# SoC test: GPIO direction and data. High nibble output, low nibble input.
#include "check.h"
.equ GPIO,      0x10002000
.equ GPIO_DIR,  0x00
.equ GPIO_DATA, 0x04
.section .text.start
.globl _start
_start:
    li   x11, GPIO

    # at reset every pin is an input and the registers read zero
    lw   x7, GPIO_DIR(x11)
    CHECK x7, 0, 2

    li   x2, 0xF0
    sw   x2, GPIO_DIR(x11)
    lw   x7, GPIO_DIR(x11)
    CHECK x7, 0xF0, 3

    li   x2, 0x96                # drive 1001 on the output pins; low bits go nowhere
    sw   x2, GPIO_DATA(x11)

    # reading DATA: output pins show what was written, input pins show the pad
    # (the testbench drives the low nibble with 0xA)
    lw   x7, GPIO_DATA(x11)
    CHECK x7, 0x9A, 4

    # an output pin reads back its own value, even if the pad is driven differently
    li   x2, 0x00
    sw   x2, GPIO_DATA(x11)
    lw   x7, GPIO_DATA(x11)
    CHECK x7, 0x0A, 5
    li   x2, 0x96
    sw   x2, GPIO_DATA(x11)
    j    test_pass
    PASS_FAIL_TAIL
