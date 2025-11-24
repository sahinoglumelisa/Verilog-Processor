module zero_extend_st(out,a);
    output [31:0] out;
    input  a;
    assign out = {30'b0,a};
endmodule