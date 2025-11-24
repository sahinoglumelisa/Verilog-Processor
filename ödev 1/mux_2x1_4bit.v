`include "mux_2x1_1bit.v"

module mux_2x1_4bit(s, a, b, y);

    input s;
    input [3:0] a, b;
    output [3:0] y;

    mux_2x1_1bit mux1(s, a[0], b[0], y[0]);
    mux_2x1_1bit mux2(s, a[1], b[1], y[1]);
    mux_2x1_1bit mux3(s, a[2], b[2], y[2]);
    mux_2x1_1bit mux4(s, a[3], b[3], y[3]);

endmodule

