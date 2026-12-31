#!/usr/bin/env bash
set -euo pipefail

/root/LLVM_Build_Rukia/bin/llvm-lit "$@" \
    /root/llvm-project/llvm/test/Rukia \
    2>&1 | grep -v "note: Did not find"
