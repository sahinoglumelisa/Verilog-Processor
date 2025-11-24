`include "main_decoder.v"
module main_decoder_tb;


    reg [6:0] op;
    

    wire memwrite, alusrc, regwrite, branch, jump;
    wire [1:0] resultsrc, immsrc, aluop;


    main_decoder dut (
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


    reg clk;
    always #5 clk = ~clk;


    initial begin
        clk = 0;
        #10 op = 7'b0000011; // lw
        #15 $display("lw: regwrite=%b, immsrc=%b, alusrc=%b, memwrite=%b, resultsrc=%b, branch=%b, aluop=%b, jump=%b", regwrite, immsrc, alusrc, memwrite, resultsrc, branch, aluop, jump);
        
        #10 op = 7'b0100011; // sw
        #15 $display("sw: regwrite=%b, immsrc=%b, alusrc=%b, memwrite=%b, resultsrc=%b, branch=%b, aluop=%b, jump=%b", regwrite, immsrc, alusrc, memwrite, resultsrc, branch, aluop, jump);
        
        #10 op = 7'b0110011; // r-type
        #15 $display("r-type: regwrite=%b, immsrc=%b, alusrc=%b, memwrite=%b, resultsrc=%b, branch=%b, aluop=%b, jump=%b", regwrite, immsrc, alusrc, memwrite, resultsrc, branch, aluop, jump);
        
        #10 op = 7'b1110011; // beq
        #15 $display("beq: regwrite=%b, immsrc=%b, alusrc=%b, memwrite=%b, resultsrc=%b, branch=%b, aluop=%b, jump=%b", regwrite, immsrc, alusrc, memwrite, resultsrc, branch, aluop, jump);
        
        #10 op = 7'b0010011; // i-type
        #15 $display("i-type: regwrite=%b, immsrc=%b, alusrc=%b, memwrite=%b, resultsrc=%b, branch=%b, aluop=%b, jump=%b", regwrite, immsrc, alusrc, memwrite, resultsrc, branch, aluop, jump);
        
        #10 op = 7'b1101111; // jal
        #15 $display("jal: regwrite=%b, immsrc=%b, alusrc=%b, memwrite=%b, resultsrc=%b, branch=%b, aluop=%b, jump=%b", regwrite, immsrc, alusrc, memwrite, resultsrc, branch, aluop, jump);
        
        // End simulation
        #10 $finish;
    end

    initial begin 
   $dumpfile("main_decoder_tb.vcd");
   $dumpvars(0,main_decoder_tb); 

    end

endmodule

//iverilog -o main_decoder_tb.vvp main_decoder_tb.v
//vvp main_decoder_tb.vvp
