`include "zero_extender_32bit.v"

module zero_extender_32bit_tb;
    reg  in;
    wire [31:0] out;

    zero_extender_32bit ze1(in,out);

    initial begin
        

        $dumpfile("zero_extender_32bit_tb.vcd");
        $dumpvars(0, zero_extender_32bit_tb);

        in=1'b1; 
        #1;
        $display("in=%b, out=%b", in, out);
        in=1'b0;
        #1;
        $display("in=%b, out=%b", in, out);
        $finish;
    end

endmodule
//iverilog -o zero_extender_32bit_tb.vvp zero_extender_32bit_tb.v
//vvp zero_extender_32bit_tb.vvp