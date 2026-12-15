# Tool image for the Hello, SoC companion code: Verilator and a bare-metal RISC-V GCC,
# both built from the upstream open-source releases at build time (Verilator tag and
# riscv-gnu-toolchain release tag are pinned below). The published image contains those programs
# under their own open-source licences; their source is at the pinned upstream tags.
# Build:  docker build -t hello-soc-tools .          (takes a long time: it compiles GCC)
FROM ubuntu:24.04 AS build
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
      build-essential git ca-certificates curl python3 perl autoconf automake autotools-dev \
      libmpc-dev libmpfr-dev libgmp-dev gawk bison flex texinfo gperf libtool patchutils bc \
      zlib1g-dev libexpat-dev ninja-build cmake libglib2.0-dev libslirp-dev help2man \
      libfl2 libfl-dev ccache \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY tools/build_tools.sh tools/build_tools.sh
ARG VERILATOR_REF=v5.054
ARG RISCV_REF=2026.10.29
RUN VERILATOR_REF=$VERILATOR_REF RISCV_REF=$RISCV_REF KEEP_SRC=0 MIN_FREE_GB=10 \
    bash tools/build_tools.sh run

FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
      build-essential python3 perl git ca-certificates make libfl2 libgmp10 libmpfr6 libmpc3 \
    && rm -rf /var/lib/apt/lists/*
COPY --from=build /src/tools/install /opt/hello-soc-tools
ENV PATH=/opt/hello-soc-tools/bin:$PATH
WORKDIR /work
