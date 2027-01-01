//===----------------------------------------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

include "llvm/Target/Target.td"

// TableGen requires at least one register and one register class.
let Namespace = "Rukia" in
def X0 : Register<"x0">;

def GPR : RegisterClass<"Rukia", [i32], 32, (add X0)>;

include "RukiaInstrInfo.td"

defm : RemapAllTargetPseudoPointerOperands<GPR>;

def RukiaInstrInfo : InstrInfo {
  let guessInstructionProperties = 0;
}

def RukiaAsmWriter : AsmWriter {
  int PassSubtarget = 1;
}

def Rukia : Target {
  let InstructionSet = RukiaInstrInfo;
  let AssemblyWriters = [RukiaAsmWriter];
}
