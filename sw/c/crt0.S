# crt0.S -- what runs first, before any C.
#
# At reset the core starts fetching at address 0. Nothing has been set up: the
# registers hold nothing useful, the data memory holds nothing useful, and C
# needs a stack. This file does the minimum, then calls main.

.equ TOHOST, 0x00010FFC          # the verdict word the testbench watches

.section .text.start
.globl _start
_start:
    la    sp, _stack_top         # C cannot run without a stack
    la    t0, _bss_start         # zero the .bss section: memory is not cleared at reset
    la    t1, _bss_end
1:  bgeu  t0, t1, 2f
    sw    zero, 0(t0)
    addi  t0, t0, 4
    j     1b
2:  call  main                   # main's return value arrives in a0

    # main returned: report 1 (pass) if it returned 0, else the value plus 1.
    la    t0, TOHOST
    seqz  t1, a0
    bnez  t1, 3f
    addi  a0, a0, 1
    sw    a0, 0(t0)
    j     4f
3:  li    t1, 1
    sw    t1, 0(t0)
4:  j     4b                     # nothing to return to: stop here
