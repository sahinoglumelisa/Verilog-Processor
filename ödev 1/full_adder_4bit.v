`include "full_adder.v"

module full_adder_4bit(a,b,cin,sum,cout);
    input [3:0]a,b;
    input cin;
    output [3:0]sum;
    output cout;


    wire [2:0] carry;
    
    full_adder FA0(a[0], b[0], cin, sum[0], carry[0]);
    full_adder FA1(a[1], b[1], carry[0], sum[1], carry[1]);
    full_adder FA2(a[2], b[2], carry[1], sum[2], carry[2]);
    full_adder FA3(a[3], b[3], carry[2], sum[3], cout);
endmodule