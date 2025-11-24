`include "alu_decoder.v"

module alu_decoder_tb();

    reg [2:0] funct3;
    reg [1:0] aluop;
    reg funct7, op5;
    wire [2:0] alucontrol;

    alu_decoder dut (funct3,aluop,funct7,op5,alucontrol);


    initial begin
        // Test case 1
        funct3 = 3'b000; aluop = 2'b00; funct7 = 0; op5 = 0; #10;
        $display(" aluop = %b, funct3 = %b, op5 = %b, funct7 = %b,  alucontrol = %b ", aluop,funct3,op5,funct7,alucontrol );
        // Test case 2
        funct3 = 3'b001; aluop = 2'b00; funct7 = 0; op5 = 0; #10;
        $display(" aluop = %b, funct3 = %b, op5 = %b, funct7 = %b,  alucontrol = %b ", aluop,funct3,op5,funct7,alucontrol );
        // Test case 3
        funct3 = 3'b000; aluop = 2'b01; funct7 = 0; op5 = 0; #10;
        $display(" aluop = %b, funct3 = %b, op5 = %b, funct7 = %b,  alucontrol = %b ", aluop,funct3,op5,funct7,alucontrol );
        // Test case 4
        funct3 = 3'b000; aluop = 2'b10; funct7 = 0; op5 = 0; #10;
        $display(" aluop = %b, funct3 = %b, op5 = %b, funct7 = %b,  alucontrol = %b ", aluop,funct3,op5,funct7,alucontrol );
        // Test case 5
        funct3 = 3'b111; aluop = 2'b10; funct7 = 0; op5 = 0; #10;
        $display(" aluop = %b, funct3 = %b, op5 = %b, funct7 = %b,  alucontrol = %b ", aluop,funct3,op5,funct7,alucontrol );
        // Test case 6
        funct3 = 3'b000; aluop = 2'b10; funct7 = 1; op5 = 0; #10;
        $display(" aluop = %b, funct3 = %b, op5 = %b, funct7 = %b,  alucontrol = %b ", aluop,funct3,op5,funct7,alucontrol );

        funct3 = 3'b101; aluop = 2'b10; funct7 = 1; op5 = 1; #10;
        $display(" aluop = %b, funct3 = %b, op5 = %b, funct7 = %b,  alucontrol = %b ", aluop,funct3,op5,funct7,alucontrol );

        $finish;
    end


    initial begin 
   $dumpfile("alu_decoder_tb.vcd");
   $dumpvars(0,alu_decoder_tb); 

end

endmodule






//iverilog -o alu_decoder_tb.vvp alu_decoder_tb.v
//vvp alu_decoder_tb.vvp
