`include "full_adder_32bit.v"
`include "zero_extender_32bit.v"
`include "and.v"
`include "xor.v"
`include "not.v"
`include "xnor3.v"
`include "mux_8x1.v"
module alu(a, b, control, result);

    input [31:0] a, b;
    input [2:0] control;
    output [31:0] result;

    wire [31:0] b_not; 
    not32 n1(b_not, b);

    wire [31:0] mux_out; 
    mux_2x1_32bit m1(control[0], b, b_not, mux_out);

    wire [31:0]  adder_sum;
    wire cout;
    full_adder_32bit fa1(mux_out, a, control[0], adder_sum, cout);

    wire [31:0] and1, xor1;
    and32 a1(and1, a, b);
    xor32 x1(xor1, a, b);


    wire control1_not;
    not(control1_not, control[1]);

    wire xor_out;
    xor x2(xor_out, adder_sum[31], a[31]);

    wire xnor3_out;
    //module xnor3(input a, input b, input c, output xnor_out);
    xnor3 aa(a[31],b[31],control[0], xnor3_out);  

    wire and_out_temp, overflow;
    and(and_out_temp, xor_out, xnor3_out);
    and(overflow, and_out_temp, control1_not);

    wire zero_ext_in;
    xor x3(zero_ext_in, overflow, adder_sum[31]);

    wire [31:0] zero_ext_out;
    zero_extender_32bit zero_ext1(zero_ext_in, zero_ext_out);


 /*module mux_8x1(d0,d1,d2,d3,d4,d5,d6,d7,s0,s1,s2,y);
);*/
    mux_8x1 mu(adder_sum, adder_sum, and1, xor1,32'b1,zero_ext_out,32'b1, 32'b1,control[0], control[1], control[2],result);
endmodule
