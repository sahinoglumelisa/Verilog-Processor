module not4(out,in1);
	input [3:0] in1;
	output [3:0] out;

	not t1(out[3], in1[3]),
		t2(out[2], in1[2]),
		t3(out[1], in1[1]),
		t4(out[0], in1[0]);
endmodule

module not8(out,in1);
	input [7:0] in1;
	output [7:0] out;

	not4 t1(out[7:4], in1[7:4]),
		 t2(out[3:0], in1[3:0]);

endmodule

module not16(out,in1);
	input [15:0] in1;
	output [15:0] out;

	not8 t1(out[15:8], in1[15:8]),
		 t2(out[7:0], in1[7:0]);
endmodule

module not32(out,in1);
	input [31:0] in1;
	output [31:0] out;

	not16 t1(out[31:16], in1[31:16]),
			t2(out[15:0], in1[15:0]);
endmodule