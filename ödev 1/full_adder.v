`include "half_adder.v"

module full_adder(a,b,cin,sum,cout);
    input a,b,cin;
    output sum,cout;

    wire sum_half, cary_half, carry_half2;

    half_adder ha1(a,b, sum_half, carry_half);
    half_adder ha2(sum_half, cin, sum, carry_half2);
    or o1(cout, carry_half, carry_half2);
endmodule