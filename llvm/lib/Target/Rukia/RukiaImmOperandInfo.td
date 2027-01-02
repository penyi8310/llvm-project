//===----------------------------------------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

// Immediate operand, prefix is "SImm" or "UImm".
class RukiaImmAsmOperand<string prefix, int width> : AsmOperandClass {
  let Name = prefix # width;
  let PredicateMethod = "is" # prefix # "<" # width # ">";
  let RenderMethod = "addImmOperands";
}

class RukiaSImmOp<int width> : Operand<i32> {
  let ParserMatchClass = RukiaImmAsmOperand<"SImm", width>;
  let DecoderMethod = "decodeSImmOperand<" # width # ">";
}

class RukiaUImmOp<int width> : Operand<i32> {
  let ParserMatchClass = RukiaImmAsmOperand<"UImm", width>;
  let DecoderMethod = "decodeUImmOperand<" # width # ">";
}

// simm1 ~ simm20, uimm1 ~ uimm20
foreach N = 1-20 in {
  def simm#N : RukiaSImmOp<N>;
  def uimm#N : RukiaUImmOp<N>;
}
