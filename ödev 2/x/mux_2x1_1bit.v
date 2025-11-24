module mux_2x1_1bit(s,a,b,y);

    input s,a,b;
    output y;
    wire half1, half2, s_not;

    not(s_not, s);

    and (half1,s,b);
    and (half2,s_not,a);
    or o1(y,half1,half2);

endmodule