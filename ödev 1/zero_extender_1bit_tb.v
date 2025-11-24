`include "zero_extender_1bit.v"

module zero_extender_1bit_tb;
    reg in;
    wire out;

    zero_extender_1bit ze1(in,out);

    initial begin

            $dumpfile("zero_extender_1bit_tb.vcd");
            $dumpvars(0,zero_extender_1bit_tb);

            in=0; 
            #1;
            in=1;
            #1;
    end

endmodule
//iverilog -o zero_extender_1bit_tb.vvp zero_extender_1bit_tb.v
//vvp zero_extender_1bit_tb.vvp