`include "zero_extender_4bit.v"

module zero_extender_32bit(
    input in,
    output [31:0] out
);

    wire a;
    assign a = 1'b0;

    zero_extender_4bit ext0(in, out[3:0]);
    zero_extender_4bit ext1(a, out[7:4]);
    zero_extender_4bit ext2(a, out[11:8]);
    zero_extender_4bit ext3(a, out[15:12]);
    zero_extender_4bit ext4(a, out[19:16]);
    zero_extender_4bit ext5(a, out[23:20]);
    zero_extender_4bit ext6(a, out[27:24]);
    zero_extender_4bit ext7(a, out[31:28]);

endmodule
