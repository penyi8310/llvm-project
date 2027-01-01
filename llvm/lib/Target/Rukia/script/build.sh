#!/usr/bin/env bash
set -euo pipefail

cmake                                         \
  -S /root/llvm-project/llvm                  \
  -B /root/LLVM_Build_Rukia                   \
  -DCMAKE_C_COMPILER=/usr/bin/clang-14        \
  -DCMAKE_CXX_COMPILER=/usr/bin/clang++-14    \
  -G Ninja                                    \
  -DCMAKE_BUILD_TYPE=Release                  \
  -DLLVM_ENABLE_ASSERTIONS=ON                 \
  -DLLVM_ENABLE_PROJECTS=clang                \
  -DLLVM_TARGETS_TO_BUILD="RISCV;AArch64"     \
  -DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD=Rukia  \
  -DLLVM_USE_LINKER=lld                       \
  -DLLVM_PARALLEL_LINK_JOBS=1

cmake                                       \
  --build /root/LLVM_Build_Rukia            \
  --target llc clang opt FileCheck llvm-mc  \
           llvm-objdump llvm-readelf        \
           count not llvm-config clang-format

# After modify src code, run ninja under build directory
# If add new file (e.g. *.td), run "cmake ." under build directory first,
# so that cmake can know the new file and ninja can track its changes
# Example :
#     cd /root/LLVM_Build_Rukia
#     ninja clang
