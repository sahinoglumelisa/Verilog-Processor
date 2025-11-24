module half_adder(a,b,sum,carry);
    input a,b;
    output sum,carry;
    xor x1(sum,a,b);
    and a1(carry,a,b);
endmodule

module full_adder(a,b,cin,sum,cout);
    input a,b,cin;
    output sum,cout;

    wire sum_half, cary_half, carry_half2;

    half_adder ha1(a,b, sum_half, carry_half);
    half_adder ha2(sum_half, cin, sum, carry_half2);
    or o1(cout, carry_half, carry_half2);
endmodule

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

module full_adder_32bit(a,b,cin,sum,cout);
    input [31:0]a,b;
    input cin;
    output [31:0]sum;
    output cout;


    wire [6:0] carry;
    
    full_adder_4bit FA0(a[3:0], b[3:0], cin, sum[3:0], carry[0]);
    full_adder_4bit FA1(a[7:4], b[7:4], carry[0], sum[7:4], carry[1]);
    full_adder_4bit FA2(a[11:8], b[11:8], carry[1], sum[11:8], carry[2]);
    full_adder_4bit FA3(a[15:12], b[15:12], carry[2], sum[15:12], carry[3]);
    full_adder_4bit FA4(a[19:16], b[19:16], carry[3], sum[19:16], carry[4]);
    full_adder_4bit FA5(a[23:20], b[23:20], carry[4], sum[23:20], carry[5]);
    full_adder_4bit FA6(a[27:24], b[27:24], carry[5], sum[27:24], carry[6]);
    full_adder_4bit FA7(a[31:28], b[31:28], carry[6], sum[31:28], cout);
endmodule

module zero_extender_1bit(in, out);
    input in;
    output out;

    or o1(out, in, 1'b0);

endmodule

module zero_extender_4bit(in, out);
    input in;
    output [3:0] out;

    wire a;
    assign a = 1'b0;
    zero_extender_1bit ze1(in, out[0]);
    zero_extender_1bit ze2(a, out[1]);
    zero_extender_1bit ze3(a, out[2]);
    zero_extender_1bit ze4(a, out[3]);

endmodule

module zero_extender_32bit(in,out);
    input in;
    output [31:0] out;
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

module and4(out,in1,in2);
	input [3:0] in1, in2;
	output [3:0] out;

	and t1(out[3], in1[3], in2[3]),
		t2(out[2], in1[2], in2[2]),
		t3(out[1], in1[1], in2[1]),
		t4(out[0], in1[0], in2[0]);
endmodule

module and8(out,in1,in2);
	input [7:0] in1, in2;
	output [7:0] out;

	and4 t1(out[7:4], in1[7:4], in2[7:4]),
		 t2(out[3:0], in1[3:0], in2[3:0]);
endmodule

module and16(out,in1,in2);
	input [15:0] in1, in2;
	output [15:0] out;

	and8 t1(out[15:8], in1[15:8], in2[15:8]),
		t2(out[7:0], in1[7:0], in2[7:0]);
endmodule

module and32(out,in1,in2);
	input [31:0] in1, in2;
	output [31:0] out;

	and16 t1(out[31:16], in1[31:16], in2[31:16]),
			t2(out[15:0], in1[15:0], in2[15:0]);
endmodule
module xor4(out,in1,in2);
	input [3:0] in1, in2;
	output [3:0] out;

	xor t1(out[3], in1[3], in2[3]),
		t2(out[2], in1[2], in2[2]),
		t3(out[1], in1[1], in2[1]),
		t4(out[0], in1[0], in2[0]);
endmodule

module xor8(out,in1,in2);
	input [7:0] in1, in2;
	output [7:0] out;

	xor4 t1(out[7:4], in1[7:4], in2[7:4]),
		 t2(out[3:0], in1[3:0], in2[3:0]);
endmodule

module xor16(out,in1,in2);
	input [15:0] in1, in2;
	output [15:0] out;

	xor8 t1(out[15:8], in1[15:8], in2[15:8]),
		t2(out[7:0], in1[7:0], in2[7:0]);
endmodule

module xor32(out,in1,in2);
	input [31:0] in1, in2;
	output [31:0] out;

	xor16 t1(out[31:16], in1[31:16], in2[31:16]),
			t2(out[15:0], in1[15:0], in2[15:0]);
endmodule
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

module xnor3(input a, input b, input c, output xnor_out);

  wire z,notz,not2;
  and a1(z,a,b);
  not n1(notz,z);
  and a2(not2, notz , c);
  not n2(xnor_out,not2);
endmodule
module mux_2x1_1bit(s,a,b,y);

    input s,a,b;
    output y;
    wire half1, half2, s_not;

    not(s_not, s);

    and (half1,s,b);
    and (half2,s_not,a);
    or o1(y,half1,half2);

endmodule

module mux_2x1_4bit(s, a, b, y);

    input s;
    input [3:0] a, b;
    output [3:0] y;

    mux_2x1_1bit mux1(s, a[0], b[0], y[0]);
    mux_2x1_1bit mux2(s, a[1], b[1], y[1]);
    mux_2x1_1bit mux3(s, a[2], b[2], y[2]);
    mux_2x1_1bit mux4(s, a[3], b[3], y[3]);

endmodule

module mux_2x1_32bit (s,a,b,y); 
    input [31:0] a, b;
    input s; 
    output [31:0] y;
    
    mux_2x1_4bit mux1(s, a[3:0], b[3:0], y[3:0]);
    mux_2x1_4bit mux2(s, a[7:4], b[7:4], y[7:4]);
    mux_2x1_4bit mux3(s, a[11:8], b[11:8], y[11:8]);
    mux_2x1_4bit mux4(s, a[15:12], b[15:12], y[15:12]);
    mux_2x1_4bit mux5(s, a[19:16], b[19:16], y[19:16]);
    mux_2x1_4bit mux6(s, a[23:20], b[23:20], y[23:20]);
    mux_2x1_4bit mux7(s, a[27:24], b[27:24], y[27:24]);
    mux_2x1_4bit mux8(s, a[31:28], b[31:28], y[31:28]);
endmodule


module mux_8x1(d0,d1,d2,d3,d4,d5,d6,d7,s0,s1,s2,y);

    input [31:0] d0,d1,d2,d3,d4,d5,d6,d7;
    input s0,s1,s2;
    output [31:0] y;

    wire [31:0] t1,t2,t3,t4,t5,t6;

    mux_2x1_32bit m1(s0,d0,d1,t1);

    mux_2x1_32bit m2(s0,d2,d3,t2);

    mux_2x1_32bit m3(s0,d4,d5,t3);

    mux_2x1_32bit m4(s0,d6,d7,t4);

    mux_2x1_32bit m5(s1,t1,t2,t5);

    mux_2x1_32bit m6(s1,t3,t4,t6);

    mux_2x1_32bit m7(s2,t5,t6,y);


endmodule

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


    /*module mux_8x1(d0,d1,d2,d3,d4,d5,d6,d7,s0,s1,s2,y););*/
    mux_8x1 mu(adder_sum, adder_sum, and1, xor1,32'b1,zero_ext_out,32'b1, 32'b1,control[0], control[1], control[2],result);
endmodule

`define WORD_SIZE 32

//  Register File
module regfile(
        addr1, addr2, addr3, data1, data2, data3, clk, wr, rst
    );
    
    // Declare Input Variables
    input clk, wr, rst;
    input [1:0] addr1, addr2, addr3;
    input [`WORD_SIZE-1:0] data3;
    
    // Declare Output Variables
    output [`WORD_SIZE-1:0] data1, data2;
    
    // Reigsters
    reg [`WORD_SIZE-1:0] register[3:0];
    initial register[0] = 32'h12345678;
    initial register[1] = 32'h9ABCDEF0;
    initial register[2] = 32'hFFFFFFFF;
    initial register[3] = 32'h00000001;
    
    assign data1 = register[addr1];
    assign data2 = register[addr2];
   
    always @(posedge clk) begin
        if(rst) begin
            register[0] <= 0;
            register[1] <= 0;
            register[2] <= 0;
            register[3] <= 0;
        end
        if(wr) begin
            register[addr3] <= data3;
        end
    end
endmodule

//iverilog -o regfile regfile.v

module datapath(
    input clk, wr, rst,
    input [1:0] addr1, addr2, addr3,
    input [31:0] data3,
    input [31:0] a, b,
    input [2:0] control,
    output [31:0] data1, data2, result);

    regfile rf(
        .addr1(addr1),
        .addr2(addr2),
        .addr3(addr3),
        .data1(data1),
        .data2(data2),
        .data3(data3),
        .clk(clk),
        .wr(wr),
        .rst(rst)
    );

    alu alu_inst(
        .a(a),
        .b(b),
        .control(control),
        .result(result)
    );

endmodule

module datapath_tb();

    reg clk, wr, rst;
    reg [1:0] addr1, addr2, addr3;
    reg [31:0] data3, a, b;
    reg [2:0] control;
    wire [31:0] data1, data2, result;

    datapath dp (
        .clk(clk),
        .wr(wr),
        .rst(rst),
        .addr1(addr1),
        .addr2(addr2),
        .addr3(addr3),
        .data3(data3),
        .a(a),
        .b(b),
        .control(control),
        .data1(data1),
        .data2(data2),
        .result(result)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        clk = 0; wr = 0; rst = 0; 

        // R0 <- R1 + R2 
        addr1 = 01; addr2 = 10; 
        control = 3'b000; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 00; 
        data3 <= result; 
        #10 wr = 0;
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);
       // R0 = 9abcdeef


        // R1 ← R2 AND R3
        addr1 = 10; addr2 = 11; 
        control = 3'b010; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 01; 
        data3 <= result; 
        #10 wr = 0; 
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);
       // R1 = 00000001

        // R3 ← R2 XOR R0
        addr1 = 10; addr2 = 00; 
        control = 3'b011; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 11; 
        data3 <= result; 
        #10 wr = 0;
        // R3 = 65432110
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);
        

        // R2 ← R1 - R3
        addr1 = 01; addr2 = 11; 
        control = 3'b001; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 10; 
        data3 <= result; 
        #10 wr = 0;
        // R2 = 9abcdef1
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);
        
        
        //----------------------------------------------------------------------------------//
        $display("------------Q2------------");
        // R1 ← 0. subtract the same value

        addr1 = 01; addr2 = 01; 
        control = 3'b001; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 01; 
        data3 <= result;
        #10 wr = 0; 

        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);

        // R0 ← -1 using slt with R3 (65432110) get 1, subtract it from R1
        addr1 = 00; addr2 = 10; 
        control = 3'b101; 
        a <= data1; b<=data2;
        #10 wr = 1; addr3 = 10; 
        data3 <= result;
        #10 wr = 0; 

        //$display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);

        addr1 = 01; addr2 = 10; 
        control = 3'b001; 
        a<=data1; b<=data2;
        #10 wr = 1; addr3 = 00; 
        data3 <= result;
        #10 wr = 0; 
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);

        //R2 ← R1 – 1 sum r1 and r0

        addr1 = 01; addr2 = 00; 
        control = 3'b000; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 10; 
        data3 <= result;
        #10 wr = 0;

        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);


        //R3 ← R0 + 1 subtract r0 from r0
        addr1 = 00; addr2 = 00; 
        control = 3'b001; 
        a <= data1; b <=data2;
        #10 wr = 1; addr3 = 11; 
        data3 <= result; 
        #10 wr = 0;
        
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);

        
        $finish;
    end


    initial begin 
   $dumpfile("Q2.vcd");
   $dumpvars(0,datapath_tb); 

end

endmodule


//iverilog -o Q2.vvp Q2.v
//vvp Q2.vvp







//iverilog -o Q1.vvp Q1.v
//vvp Q1.vvp
