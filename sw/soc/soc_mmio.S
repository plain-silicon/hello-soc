# SoC test: the core reaches memory and both peripherals through the bus.
#include "check.h"
.equ UART,      0x10000000
.equ UART_TX,   0x00
.equ UART_STAT, 0x04
.equ GPIO,      0x10002000
.equ GPIO_DIR,  0x00
.equ GPIO_DATA, 0x04
.section .text.start
.globl _start
_start:
    # --- data SRAM through the bus, word and sub-word, neighbours untouched
    li   x10, 0x10000
    li   x1,  -1
    sw   x1,  0(x10)
    li   x2,  0x12
    sb   x2,  1(x10)
    lw   x3,  0(x10)
    CHECK x3, 0xFFFF12FF, 2
    li   x2,  0xBEEF
    sh   x2,  2(x10)
    lw   x3,  0(x10)
    CHECK x3, 0xBEEF12FF, 3
    lbu  x3,  3(x10)
    CHECK x3, 0xBE, 4
    lb   x3,  3(x10)
    CHECK x3, 0xFFFFFFBE, 5

    # --- GPIO: low nibble is output, high nibble is input (driven by the testbench)
    li   x11, GPIO
    li   x2,  0x0F
    sw   x2,  GPIO_DIR(x11)
    li   x2,  0xA5
    sw   x2,  GPIO_DATA(x11)
    lw   x3,  GPIO_DATA(x11)        # outputs read back what was written (0x05),
    andi x4,  x3, 0x0F              # inputs read the pins
    CHECK x4, 0x05, 6
    lw   x3,  GPIO_DATA(x11)
    srli x4,  x3, 4
    CHECK x4, 0x0C, 7               # testbench drives gpio_ext = 0xC0

    # --- an empty peripheral slot and an unmapped address answer, they do not hang
    li   x12, 0x10001000            # inside the APB window, no peripheral there
    lw   x3,  0(x12)
    CHECK x3, 0, 8
    li   x12, 0x20000000            # no subordinate at all
    lw   x3,  0(x12)
    CHECK x3, 0, 9
    sw   x1,  0(x12)

    # --- the data SRAM is exactly 4 KB: the next 4 KB must not mirror it
    li   x10, 0x10000
    li   x2,  0x5A5A1234
    sw   x2,  0(x10)
    li   x12, 0x11000
    lw   x3,  0(x12)
    CHECK x3, 0, 10
    li   x12, 0x18000
    lw   x3,  0(x12)
    CHECK x3, 0, 11
    lw   x3,  0(x10)
    CHECK x3, 0x5A5A1234, 12

    # --- UART: send "OK\n", waiting for the transmitter to be free before each byte
    li   x13, UART
    li   x5,  'O'
    jal  x1, uart_put
    li   x5,  'K'
    jal  x1, uart_put
    li   x5,  '\n'
    jal  x1, uart_put
    j    test_pass

uart_put:                           # x5 = byte, x13 = UART base, return address in x1
1:  lw   x6, UART_STAT(x13)
    andi x6, x6, 1                  # bit 0 = transmitter busy
    bnez x6, 1b
    sw   x5, UART_TX(x13)
    jalr x0, 0(x1)

    PASS_FAIL_TAIL
