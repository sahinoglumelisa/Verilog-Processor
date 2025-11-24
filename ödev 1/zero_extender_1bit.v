module zero_extender_1bit(in, out);
    input in;
    output out;

    or o1(out, in, 1'b0);

endmodule
