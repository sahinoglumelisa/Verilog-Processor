`include "ALU.v"

module alu_tb();

    reg [31:0] a, b;
    reg [2:0] control;
    wire [31:0] result;

    alu alu_inst(a, b, control, result);

    initial begin
        // Addition
        a = 32'h00000001; // 1
        b = 32'h00000005; // 5
        control = 3'b000; // Addition operation
        #10 $display("a = %d, b = %d, control = %b, result = %d", a, b, control, result);

        // Subtraction
        a = 32'b00000000000000000000000000001010;  // 10
        b = 32'b00000000000000000000000000000011; // 3
        control = 3'b001; // Subtraction operation
        #10 $display("a = %d, b = %d, control = %b, result = %d", a, b, control, result);

        //  AND
        a = 32'b00000000000000000000000000001010; 
        b = 32'b00000000000000000000000000000011; 
        control = 3'b010; // Bitwise AND operation
        #10 $display("a = %b, b = %b, control = %b, result = %b", a, b, control, result);

        // XOR
        a = 32'b00000000000000000000000000001010; 
        b = 32'b00000000000000000000000000000101; 
        control = 3'b011; // Bitwise XOR operation
        #10 $display("a = %b, b = %b, control = %b, result = %b", a, b, control, result);

        // SLT
        #10 
        a = 32'b11111111111111111111111111111111;
        b = 32'b1;

        control = 3'b101; // slt
        #10;
        $display("a = %h, b = %h, control = %b, result = %b", a, b, control, result);

        // Addition
        a = 32'h0000000A; // 10
        b = 32'h0000000F; // 15
        control = 3'b000; 
        #10 $display("a = %d, b = %d, control = %b, result = %d", a, b, control, result);

        // Subtraction
        a = 32'h0000000F; // 15
        b = 32'h0000000A; // 10
        control = 3'b001; 
        #10 $display("a = %d, b = %d, control = %b, result = %d", a, b, control, result);

        // Bitwise AND
        a = 32'b11110000_11001100_10101010_00001111; 
        b = 32'b10101010_01010101_11110000_00001111; 
        control = 3'b010; 
        #10 $display("a = %b, b = %b, control = %b, result = %b", a, b, control, result);

        // Bitwise XOR
        a = 32'b11110000_11001100_10101010_00001111; 
        b = 32'b10101010_01010101_11110000_00001111; 
        control = 3'b011; 
        #10 $display("a = %b, b = %b, control = %b, result = %b", a, b, control, result);

        // Set Less Than (SLT)
        a = 32'h543235; // -1 
        b = 32'h00000000; // 0
        control = 3'b101; 
        #10 $display("a = %d, b = %d, control = %b, result = %b", a, b, control, result);

        $finish;
    end


initial begin 
   $dumpfile("alu_tb.vcd");
   $dumpvars(0,alu_tb); 

end

endmodule


//iverilog -o alu_tb.vvp alu_tb.v
//vvp alu_tb.vvp
