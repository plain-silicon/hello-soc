# Self-checking helpers for the bare core tests.
# The program reports its result by storing to TOHOST (last word of data SRAM):
#   1 = pass,  any value >= 2 = the number of the check that failed.
.equ TOHOST, 0x00010FFC

# CHECK reg, value, n : if reg != value, report failure n.
.macro CHECK reg, val, n
    li   t6, \val
    li   t5, \n
    bne  \reg, t6, test_fail
.endm

# CHECKR a, b, n : if register a != register b, report failure n.
.macro CHECKR a, b, n
    li   t5, \n
    bne  \a, \b, test_fail
.endm

.macro PASS_FAIL_TAIL
test_fail:
    li   t6, TOHOST
    sw   t5, 0(t6)
1:  j    1b
test_pass:
    li   t6, TOHOST
    li   t5, 1
    sw   t5, 0(t6)
1:  j    1b
.endm
