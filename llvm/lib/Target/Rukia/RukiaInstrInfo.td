//===----------------------------------------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

class RukiaInst<dag outs, dag ins, string mnemonic, string argstr>
    : Instruction {
  let Namespace = "Rukia";
  let Size = 4;

  let OutOperandList = outs;
  let InOperandList = ins;
  let AsmString = mnemonic # !if(!empty(argstr), "", "\t" # argstr);

  bits<32> Inst;
}

def ECALL : RukiaInst<(outs), (ins), "ecall", ""> {
  let Inst{31-20} = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}; // imm12
  let Inst{19-15} = {0, 0, 0, 0, 0};                      // rs1
  let Inst{14-12} = {0, 0, 0};                            // funct3
  let Inst{11-7} = {0, 0, 0, 0, 0};                       // rd
  let Inst{6-0} = {1, 1, 1, 0, 0, 1, 1};                  // opcode (SYSTEM)

  let hasSideEffects = 1;
  let mayLoad = 0;
  let mayStore = 0;
}

def ADD : RukiaInst<(outs GPR:$rd), (ins GPR:$rs1, GPR:$rs2),
                    "add", "$rd, $rs1, $rs2"> {
  bits<5> rs2;
  bits<5> rs1;
  bits<5> rd;

  let Inst{31-25} = {0, 0, 0, 0, 0, 0, 0}; // funct7
  let Inst{24-20} = rs2;
  let Inst{19-15} = rs1;
  let Inst{14-12} = {0, 0, 0};             // funct3
  let Inst{11-7} = rd;
  let Inst{6-0} = {0, 1, 1, 0, 0, 1, 1};   // opcode (OP)

  let hasSideEffects = 0;
  let mayLoad = 0;
  let mayStore = 0;
}

def ADDI : RukiaInst<(outs GPR:$rd), (ins GPR:$rs1, simm12:$imm12),
                     "addi", "$rd, $rs1, $imm12"> {
  bits<12> imm12;
  bits<5> rs1;
  bits<5> rd;

  let Inst{31-20} = imm12;
  let Inst{19-15} = rs1;
  let Inst{14-12} = {0, 0, 0};           // funct3
  let Inst{11-7} = rd;
  let Inst{6-0} = {0, 0, 1, 0, 0, 1, 1}; // opcode (OP-IMM)

  let hasSideEffects = 0;
  let mayLoad = 0;
  let mayStore = 0;
}
