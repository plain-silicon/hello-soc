# SoC test: writing TX_DATA while the transmitter is busy loses the byte.
# (This documents the behaviour software must respect by polling STATUS first.)
#include "check.h"
.equ UART,      0x10000000
.equ UART_TX,   0x00
.equ UART_STAT, 0x04
.section .text.start
.globl _start
_start:
    li   x13, UART
    li   x5, 'A'
    sw   x5, UART_TX(x13)        # starts sending 'A'
    li   x5, 'B'
    sw   x5, UART_TX(x13)        # transmitter is busy: this byte is dropped
1:  lw   x6, UART_STAT(x13)
    andi x6, x6, 1
    bnez x6, 1b                  # wait for 'A' to finish
    li   x5, 'C'
    sw   x5, UART_TX(x13)
2:  lw   x6, UART_STAT(x13)
    andi x6, x6, 1
    bnez x6, 2b
    j    test_pass
    PASS_FAIL_TAIL
