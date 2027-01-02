//===----------------------------------------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

include "llvm/Target/Target.td"

include "RukiaRegisterInfo.td"
include "RukiaImmOperandInfo.td"
include "RukiaInstrInfo.td"

defm : RemapAllTargetPseudoPointerOperands<GPR>;

def RukiaInstrInfo : InstrInfo {
  let guessInstructionProperties = 0;
}

def RukiaAsmParser : AsmParser {
  let ShouldEmitMatchRegisterAltName = 1;
}

def RukiaAsmWriter : AsmWriter {
  int PassSubtarget = 1;
}

def Rukia : Target {
  let InstructionSet = RukiaInstrInfo;
  let AssemblyParsers = [RukiaAsmParser];
  let AssemblyWriters = [RukiaAsmWriter];
}
