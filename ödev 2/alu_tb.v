`include "ALU.v"

module alu_tb();

    reg [31:0] a, b;
    reg [2:0] control;
    wire [31:0] result;
    wire zero;

    alu dut(
        .a(a),
        .b(b),
        .control(control),
        .result(result),
        .zero(zero)
    );

    initial begin 
   $dumpfile("alu_tb.vcd");
   $dumpvars(0,alu_tb); 

    end



    initial begin
        $dumpfile("alu_tb.vcd");
        $dumpvars(0, alu_tb);

        // Test case 1: Addition
        a = 32'h00000001;
        b = 32'h00000002;
        control = 3'b000;
        #10;
        $display("a = %h, b = %h, control = %b, result = %h, zero = %b", a, b, control, result, zero);

        // Test case 2: Subtraction
        a = 32'h00000004;
        b = 32'h00000002;
        control = 3'b001;
        #10;
        $display("a = %h, b = %h, control = %b, result = %h, zero = %b", a, b, control, result, zero);

        // Test case 3: AND
        a = 32'h0000000F;
        b = 32'h0000000A;
        control = 3'b010;
        #10;
        $display("a = %b, b = %b, control = %b, result = %b, zero = %b", a, b, control, result, zero);

        // Test case 4: OR
        a = 32'h0000000F;
        b = 32'h0000000A;
        control = 3'b011;
        #10;
        $display("a = %b, b = %b, control = %b, result = %b, zero = %b", a, b, control, result, zero);

        // Test case 5: XOR
        a = 32'h0000000F;
        b = 32'h0000000A;
        control = 3'b100;
        #10;
        $display("a = %h, b = %h, control = %b, result = %h, zero = %b", a, b, control, result, zero);

        // Test case 6: SLT (a < b)
        a = 32'h00000001;
        b = 32'h00000002;
        control = 3'b101;
        #10;
        $display("a = %h, b = %h, control = %b, result = %h, zero = %b", a, b, control, result, zero);

        // Test case 7: SLT (a > b)
        a = 32'h00000003;
        b = 32'h00000002;
        control = 3'b101;
        #10;
        $display("a = %h, b = %h, control = %b, result = %h, zero = %b", a, b, control, result, zero);

        // Test case 8: subtraction
        a = 32'h00000002;
        b = 32'h00000002;
        control = 3'b001;
        #10;
        $display("a = %h, b = %h, control = %b, result = %h, zero = %b", a, b, control, result, zero);

         // Test case 9: shift right
        a = 32'h00000002;
        b = 32'h00000001;
        control = 3'b111;
        #10;
        $display("a = %h, b = %h, control = %b, result = %h, zero = %b", a, b, control, result, zero);

        $finish;
    end
    

endmodule






//iverilog -o alu_tb.vvp alu_tb.v
//vvp alu_tb.vvp
