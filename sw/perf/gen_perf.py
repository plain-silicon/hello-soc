#!/usr/bin/env python3
"""Write six small programs whose cycle counts show what each hazard costs:
   independent instructions, a dependent chain, load-use pairs against the same loads
   without a dependency, and taken against not-taken branches.
   Each runs N copies of a pattern, then reports pass to TOHOST."""
N = 100
hdr = '#include "check.h"\n.section .text.start\n.globl _start\n_start:\n    li x10, 0x10000\n    sw x0, 0(x10)\n'
tail = '    j test_pass\n    PASS_FAIL_TAIL\n'
prog = {}
prog['indep'] = hdr + ''.join('    addi x%d, x0, %d\n' % (1 + i % 8, i % 100) for i in range(N)) + tail
prog['chain'] = hdr + '    li x1, 0\n' + '    addi x1, x1, 1\n' * N + tail
prog['loaduse'] = hdr + ''.join('    lw x3, 0(x10)\n    add x4, x3, x3\n' for i in range(N // 2)) + tail
prog['loadfree'] = hdr + ''.join('    lw x3, 0(x10)\n    addi x5, x0, 1\n' for i in range(N // 2)) + tail
prog['branch'] = hdr + '    li x1, 0\n    li x2, %d\n1:  addi x1, x1, 1\n    bne x1, x2, 1b\n' % (N // 2) + tail
prog['nottaken'] = hdr + '    li x1, 0\n' + ''.join('    bne x0, x0, 1f\n1:  addi x1, x1, 1\n' for i in range(N // 2)) + tail
import sys, os
out = sys.argv[1]
for k, v in prog.items():
    open(os.path.join(out, 'perf_%s.S' % k), 'w').write(v)
