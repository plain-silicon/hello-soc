# SoC test: UART transmit and receive, checked with the TX pin looped back to the RX pin.
#include "check.h"
.equ UART,      0x10000000
.equ UART_TX,   0x00
.equ UART_STAT, 0x04
.equ UART_RX,   0x08
.equ UART_BAUD, 0x0C

# SENDRECV byte, n : send one byte, wait until it comes back, check it, check the flags.
.macro SENDRECV byte, n
1:  lw   x6, UART_STAT(x13)
    andi x6, x6, 1               # bit 0: transmitter busy
    bnez x6, 1b
    li   x5, \byte
    sw   x5, UART_TX(x13)
2:  lw   x6, UART_STAT(x13)
    andi x6, x6, 2               # bit 1: a received byte is waiting
    beqz x6, 2b
    lw   x7, UART_RX(x13)
    CHECK x7, \byte, \n
    lw   x6, UART_STAT(x13)
    andi x6, x6, 2
    CHECK x6, 0, \n+1            # reading RX_DATA must have cleared the flag
.endm

.section .text.start
.globl _start
_start:
    li   x13, UART

    # the reset value of BAUD_DIV is 50 MHz / 115200 = 434
    lw   x7, UART_BAUD(x13)
    CHECK x7, 434, 2

    SENDRECV 0x55, 3             # alternating bits
    SENDRECV 0xA3, 5
    SENDRECV 0x00, 7             # all zeros: only the start bit separates it from idle
    SENDRECV 0xFF, 9             # all ones

    # a faster baud rate: 40 clock cycles per bit
    li   x5, 40
    sw   x5, UART_BAUD(x13)
    lw   x7, UART_BAUD(x13)
    CHECK x7, 40, 11
    SENDRECV 0x3C, 12
    SENDRECV 0xC3, 14

    j    test_pass
    PASS_FAIL_TAIL
