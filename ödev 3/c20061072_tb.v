`include "q1.v"

module q1_tb();
    reg clk = 0;
    always #5 clk = ~clk;
    wire [31:0] ALUResult,Result,Instr,PCTarget,PCPlus4,PCNext,PC,RD1,RD2,SrcB,DataMemOut;
    wire PCSrc,reg_write,Zero;

    processor processor1(clk,ALUResult,Result,Instr,PCSrc,PCPlus4,PCTarget,PCNext,PC,RD1,RD2,SrcB,DataMemOut,reg_write,Zero);
    initial begin
        #3100;
        $finish;
    end
    initial begin
        $dumpfile("q1_tb.vcd");
        $dumpvars(0,q1_tb);
    end 
endmodule