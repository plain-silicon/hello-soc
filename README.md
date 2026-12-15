# Hello, SoC: companion code

The code that goes with the book *Hello, SoC: Build, Run and Verify a Tiny RISC-V System on Chip, and Learn Why Every Block Is There* by vlsizen (PlainSilicon Press).

The book, a free sample chapter and the companion lab pack are at [plainsilicon.com/books/hello-soc](https://plainsilicon.com/books/hello-soc/).

It is a small, complete system on a chip, written in SystemVerilog and simulated with open-source tools:

- a 5-stage RV32I core with forwarding and hazard handling
- an AHB-Lite bus, with an interconnect and a bridge to a simple APB bus
- two memories, a UART and a GPIO block
- a C program that prints `hello, world` over the UART

Everything here runs on a normal Linux machine. No licences and no commercial tools are needed.

## Run it

You need Verilator and a bare-metal RISC-V GCC (`riscv32-unknown-elf-gcc`, built for rv32i / ilp32). Pick one way to get them.

1. **GitHub Codespaces or VS Code Dev Containers.** Open this repository in a Codespace, or use "Reopen in Container" in VS Code. The tools are already installed.
2. **Docker.** `docker build -t hello-soc-tools .` builds an image with both tools. It compiles GCC, so it takes a long time.
3. **Your own machine.** `bash tools/build_tools.sh run` downloads and builds both tools into `tools/install/`. About 15 GB of disk and an hour or more. Run `bash tools/build_tools.sh check` first to see whether your machine is ready.

Then run the whole regression:

```
bash sim/run_tests.sh
```

It builds each test, runs it, and prints one `PASS` or `FAIL` line each. Last line: `N passed, 0 failed`. Pass a word to run only the tests whose name contains it, for example `bash sim/run_tests.sh bridge`.

Tested with Verilator 5.054 and a RISC-V GCC 16.1.0 (rv32i, ilp32). Other versions may work; these are the ones the book was written against.

## Look at a waveform

```
bash sim/waves.sh hello      # the C program that prints "hello, world"
bash sim/waves.sh bridge     # the AHB-to-APB bridge on its own
```

Each run writes a waveform file to `sim/waves/`. Open it in a free viewer such as GTKWave or Surfer. Add `vcd` as a second word for a plain VCD file instead of the smaller default FST.

## What is where

| Folder | Contents |
|---|---|
| `rtl/` | The design |
| `tb/` | Self-checking testbenches |
| `sw/` | Assembly and C programs, start-up code, linker scripts, build scripts |
| `sim/` | The test runner, a mutation check (`mutants.py`), a clock-domain check, coverage |
| `tools/` | Script that builds Verilator and the RISC-V GCC from upstream sources |

## Memory map

| Address | Block |
|---|---|
| `0x0000_0000` | Instruction memory |
| `0x0001_0000` | Data memory |
| `0x1000_0000` | UART |
| `0x1000_2000` | GPIO |

## Mutation check

`python3 sim/mutants.py` breaks the design on purpose in 24 different ways and checks that the tests notice each one. A test suite that passes on a broken design is not testing much.

## The book and the lab pack

The book explains every block of this design, chapter by chapter. The companion lab pack, sold separately, adds a lab sheet per chapter with ready-made waveform recordings, worked exercise solutions and a guide to reading this RTL. Every recording in the pack can be remade from this repository: each lab sheet gives the commands. See [plainsilicon.com/books/hello-soc](https://plainsilicon.com/books/hello-soc/).

## Support

This is a companion to a book, not a product. Please open an issue for a bug or a correction. There is no other support.

## Licence

Apache License 2.0; see `LICENSE` and `NOTICE`. This covers the code in this repository. The text, figures and exercises of the book are separate and are not covered by this licence.

RISC-V is a trademark of RISC-V International. Arm, AMBA, AHB and APB are trademarks of Arm Limited. This project is not affiliated with or endorsed by either, and it does not claim conformance to any specification.
