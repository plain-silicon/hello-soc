#!/usr/bin/env python3
"""Structural check of the clock-domain discipline (a lint, not a formal CDC tool).

Rule: a signal that comes from outside the clock domain may only be used as the right-hand
side of ONE non-blocking assignment to a first flop; that flop may only be used as the
right-hand side of ONE non-blocking assignment to a second flop; only the second flop may
be used anywhere else. Checked for every pin that comes from outside the chip.

Prints "RESULT: PASS" or "RESULT: FAIL" and the reasons."""
import os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
RTL = os.environ.get("HELLOSOC_RTL", os.path.join(HERE, "..", "rtl"))

# file, the name the outside signal has inside that file
ASYNC = [("uart.sv", "uart_rx"), ("gpio.sv", "gpio_in")]


def uses(text, name):
    """Lines (stripped of comments) that mention `name` as a whole word."""
    out = []
    for n, line in enumerate(text.splitlines(), 1):
        code = line.split("//")[0]
        if re.search(r"\b%s\b" % re.escape(name), code):
            out.append((n, code.strip()))
    return out


CONST = r"\d+'[bhd][0-9a-fA-F_]+"


def real_uses(text, name):
    """Uses of `name` that matter: not a declaration, and not a reset-to-constant assignment."""
    out = []
    for n, code in uses(text, name):
        if re.match(r"(input|output|logic|wire)\b", code) and "=" not in code:
            continue        # a plain declaration, not a use
        if re.match(r"%s\s*<=\s*%s\s*;" % (re.escape(name), CONST), code):
            continue
        out.append(code)
    return out


errors = []
for fname, sig in ASYNC:
    text = open(os.path.join(RTL, fname)).read()
    u = real_uses(text, sig)
    m = re.match(r"(\w+)\s*<=\s*%s\s*;" % re.escape(sig), u[0]) if len(u) == 1 else None
    if not m:
        errors.append("%s: '%s' must be used exactly once, as `flop <= %s;` (found: %s)" % (fname, sig, sig, u))
        continue
    f1 = m.group(1)
    u1 = real_uses(text, f1)
    # the first flop's own assignment is use #0 (`f1 <= sig;`); the only other use allowed is `f2 <= f1;`
    u1 = [x for x in u1 if not re.match(r"%s\s*<=\s*%s\s*;" % (re.escape(f1), re.escape(sig)), x)]
    if not (len(u1) == 1 and re.match(r"\w+\s*<=\s*%s\s*;" % re.escape(f1), u1[0])):
        errors.append("%s: first flop '%s' must feed exactly one second flop and nothing else (found: %s)" % (fname, f1, u1))
print("\n".join(errors) if errors else "all asynchronous inputs pass through two flops")
print("RESULT: FAIL" if errors else "RESULT: PASS")
sys.exit(1 if errors else 0)
