`include "alu_decoder.v"
`include "main_decoder.v"

module control_unit(
    input [6:0] op,
    input [2:0] funct3,
    input funct7, 
    input zero,

    output pcsrc, memwrite, alusrc, regwrite, branch, jump,
    output [1:0] resultsrc, immsrc,
    output [2:0] alucontrol

);

wire [1:0] aluop;

main_decoder maindec_inst(
    .op(op),
    .memwrite(memwrite),
    .alusrc(alusrc),
    .regwrite(regwrite),
    .branch(branch),
    .jump(jump),
    .resultsrc(resultsrc),
    .immsrc(immsrc),
    .aluop(aluop)
);


alu_decoder aludec_inst(
    .funct3(funct3),
    .aluop(aluop),
    .funct7(funct7),
    .op5(op[5]),
    .alucontrol(alucontrol)
);

assign pcsrc = ((branch & zero) | jump);


endmodule