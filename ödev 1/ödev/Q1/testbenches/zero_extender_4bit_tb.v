`include "zero_extender_4bit.v"

module zero_extender_4bit_tb;
    reg  in;
    wire [3:0] out;
    integer i;

    zero_extender_4bit ze1(in,out);

    initial begin

        in=1'b0; 
        #1;

        $display("in=%b, out=%b", in, out);

        in=1'b1;
        #1;

        $display("in=%b, out=%b", in, out);

        $finish;
    end

    initial begin
        $dumpfile("zero_extender_4bit_tb.vcd");
        $dumpvars(0,zero_extender_4bit_tb);
    end

endmodule
//iverilog -o zero_extender_4bit_tb.vvp zero_extender_4bit_tb.v
//vvp zero_extender_4bit_tb.vvp