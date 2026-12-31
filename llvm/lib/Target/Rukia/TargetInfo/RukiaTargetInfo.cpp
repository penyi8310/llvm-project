//===----------------------------------------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#include "TargetInfo/RukiaTargetInfo.h"
#include "llvm/MC/TargetRegistry.h"

using namespace llvm;

Target &llvm::getTheRukiaTarget() {
  static Target TheRukiaTarget;
  return TheRukiaTarget;
}

extern "C" LLVM_ABI LLVM_EXTERNAL_VISIBILITY void
LLVMInitializeRukiaTargetInfo() {
  RegisterTarget<Triple::rukia> X(getTheRukiaTarget(), "rukia",
                                  "Rukia (32-bit, little endian)", "Rukia");
}
