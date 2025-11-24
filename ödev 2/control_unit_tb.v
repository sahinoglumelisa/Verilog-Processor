`include "control_unit.v"
module control_unit_tb;


    reg [6:0] op;
    reg [2:0] funct3;
    reg funct7;
    reg zero;


    wire pcsrc, memwrite, alusrc, regwrite, branch, jump;
    wire [1:0] resultsrc, immsrc;
    wire [2:0] alucontrol;

    control_unit dut (
        .op(op),
        .funct3(funct3),
        .funct7(funct7),
        .zero(zero),
        .pcsrc(pcsrc),
        .memwrite(memwrite),
        .alusrc(alusrc),
        .regwrite(regwrite),
        .branch(branch),
        .jump(jump),
        .resultsrc(resultsrc),
        .immsrc(immsrc),
        .alucontrol(alucontrol)
    );


    reg clk;
    always #5 clk = ~clk;


    initial begin
        clk = 0;
        // lw
        op = 7'b0000011;
        funct3 = 3'b010;
        funct7 = 1'b0;
        zero = 1'b0;
        #10 $display("lw: pcsrc=%b, memwrite=%b, alusrc=%b, regwrite=%b, branch=%b, jump=%b, resultsrc=%b, immsrc=%b, alucontrol=%b", pcsrc, memwrite, alusrc, regwrite, branch, jump, resultsrc, immsrc, alucontrol);

        // sw
        op = 7'b0100011;
        funct3 = 3'b010;
        funct7 = 1'b0;
        zero = 1'b0;
        #10 $display("sw: pcsrc=%b, memwrite=%b, alusrc=%b, regwrite=%b, branch=%b, jump=%b, resultsrc=%b, immsrc=%b, alucontrol=%b", pcsrc, memwrite, alusrc, regwrite, branch, jump, resultsrc, immsrc, alucontrol);

        // r-type
        op = 7'b0110011;
        funct3 = 3'b111;
        funct7 = 1'b0;
        zero = 1'b0;
        #10 $display("r-type: pcsrc=%b, memwrite=%b, alusrc=%b, regwrite=%b, branch=%b, jump=%b, resultsrc=%b, immsrc=%b, alucontrol=%b", pcsrc, memwrite, alusrc, regwrite, branch, jump, resultsrc, immsrc, alucontrol);

        // beq
        op = 7'b1110011;
        funct3 = 3'b000;
        funct7 = 1'b0;
        zero = 1'b1;
        #10 $display("beq: pcsrc=%b, memwrite=%b, alusrc=%b, regwrite=%b, branch=%b, jump=%b, resultsrc=%b, immsrc=%b, alucontrol=%b", pcsrc, memwrite, alusrc, regwrite, branch, jump, resultsrc, immsrc, alucontrol);

        // i-type
        op = 7'b0010011;
        funct3 = 3'b000;
        funct7 = 1'b0;
        zero = 1'b0;
        #10 $display("i-type: pcsrc=%b, memwrite=%b, alusrc=%b, regwrite=%b, branch=%b, jump=%b, resultsrc=%b, immsrc=%b, alucontrol=%b", pcsrc, memwrite, alusrc, regwrite, branch, jump, resultsrc, immsrc, alucontrol);

        // jal
        op = 7'b1101111;
        funct3 = 3'b000;
        funct7 = 1'b0;
        zero = 1'b0;
        #10 $display("jal: pcsrc=%b, memwrite=%b, alusrc=%b, regwrite=%b, branch=%b, jump=%b, resultsrc=%b, immsrc=%b, alucontrol=%b", pcsrc, memwrite, alusrc, regwrite, branch, jump, resultsrc, immsrc, alucontrol);

        #10 $finish;
    end

    initial begin 
   $dumpfile("control_unit_tb.vcd");
   $dumpvars(0,control_unit_tb); 

    end

endmodule






//iverilog -o control_unit_tb.vvp control_unit_tb.v
//vvp control_unit_tb.vvp
