//===----------------------------------------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#ifndef LLVM_LIB_TARGET_RUKIA_MCTARGETDESC_RUKIAMCASMINFO_H
#define LLVM_LIB_TARGET_RUKIA_MCTARGETDESC_RUKIAMCASMINFO_H

#include "llvm/MC/MCAsmInfoELF.h"

namespace llvm {
class Triple;

class RukiaMCAsmInfo : public MCAsmInfoELF {
  void anchor() override;

public:
  explicit RukiaMCAsmInfo(const Triple &TargetTriple,
                          const MCTargetOptions &Options);
};

} // namespace llvm

#endif
