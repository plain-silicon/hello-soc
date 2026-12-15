# Source this from bash:  . tools/env.sh
# Puts the tools built by tools/build_tools.sh (if present) on the PATH.
# Skip this file's effect entirely if verilator and riscv32-unknown-elf-gcc are already on your PATH.
_HS_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [ -d "$_HS_ROOT/tools/install/bin" ]; then
  export PATH="$_HS_ROOT/tools/install/bin:$PATH"
fi
unset _HS_ROOT
