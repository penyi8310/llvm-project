//===----------------------------------------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#ifndef LLVM_LIB_TARGET_RUKIA_MCTARGETDESC_RUKIAMCTARGETDESC_H
#define LLVM_LIB_TARGET_RUKIA_MCTARGETDESC_RUKIAMCTARGETDESC_H

namespace llvm {

class MCCodeEmitter;
class MCContext;
class MCInstrInfo;

MCCodeEmitter *createRukiaMCCodeEmitter(const MCInstrInfo &MCII,
                                        MCContext &Ctx);

} // namespace llvm

#define GET_REGINFO_ENUM
#include "RukiaGenRegisterInfo.inc"

#define GET_INSTRINFO_ENUM
#include "RukiaGenInstrInfo.inc"

#endif // LLVM_LIB_TARGET_RUKIA_MCTARGETDESC_RUKIAMCTARGETDESC_H
