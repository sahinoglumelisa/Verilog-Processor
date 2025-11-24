`include "zero_extender_1bit.v"

module zero_extender_4bit(in, out);
    input in;
    output [3:0] out;

    wire a;
    assign a = 1'b0;
    zero_extender_1bit ze1(in, out[0]);
    zero_extender_1bit ze2(a, out[1]);
    zero_extender_1bit ze3(a, out[2]);
    zero_extender_1bit ze4(a, out[3]);

endmodule


/*
module zero_extender_1bit(in, out);
    input in;
    output out;

    or o1(out, in, 1'b0);

endmodule
*/