#!/usr/bin/env bash
set -euo pipefail

RUKIA="/root/llvm-project/llvm/lib/Target/Rukia"
CLANG_FORMAT="/root/LLVM_Build_Rukia/bin/clang-format"

# Show what will be modified
find "${RUKIA}" -name '*.cpp' -exec "${CLANG_FORMAT}" --dry-run {} +
find "${RUKIA}" -name '*.h'   -exec "${CLANG_FORMAT}" --dry-run {} +

# Modify
find "${RUKIA}" -name '*.cpp' -exec "${CLANG_FORMAT}" -i {} +
find "${RUKIA}" -name '*.h'   -exec "${CLANG_FORMAT}" -i {} +
