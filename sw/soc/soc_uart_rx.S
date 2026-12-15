# SoC test: receive a byte sent by the outside world (the testbench), not by our own transmitter.
#include "check.h"
.equ UART,      0x10000000
.equ UART_STAT, 0x04
.equ UART_RX,   0x08
.section .text.start
.globl _start
_start:
    li   x13, UART
1:  lw   x6, UART_STAT(x13)
    andi x6, x6, 2
    beqz x6, 1b                  # wait for a byte to arrive
    lw   x7, UART_RX(x13)
    CHECK x7, 0x6B, 2
    j    test_pass
    PASS_FAIL_TAIL
