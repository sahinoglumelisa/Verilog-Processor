`include "mux_2x1_32bit.v"
module mux_5x1(d0,d1,d2,d3,d4,s0,s1,s2,y);

input [31:0] d0,d1,d2,d3,d4;
input s0, s1,s2;
output [31:0] y;

wire [31:0] t1,t2,t3;

mux_2x1_32bit m1(s0,d0,d1,t1);

mux_2x1_32bit m2(s0,d2,d3,t2);

mux_2x1_32bit m3(s1,t1,t2,t3);

mux_2x1_32bit m4(s2,t3,d4,y);

endmodule
