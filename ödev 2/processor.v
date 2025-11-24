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

module adder(out,a,b);
    output [31:0] out;
    input [31:0] a,b;
    
    assign out = a + b;  
endmodule


module mux_2x1_32(out,a,b,select);
    input [31:0] a,b;
    input select;
    output [31:0] out;
    
    assign out = select ? a : b;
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
  //assign xnor_out = ~(a ^ b) ^ c; // XNOR operation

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


module shift_arithmetic_right
  (
   input  [31:0] a,
   input  [31:0] b,
   output reg [31:0] data_out
   );

  reg [31:0] shifted_a;
    integer i;
  always @* begin
    shifted_a = a;
    for ( i = 0; i < 32; i = i + 1) begin
      if (i < b) begin
        shifted_a[31-i] = a[31];
      end else begin
        shifted_a[31-i] = a[31-i+b];
      end
    end
    data_out = shifted_a;
  end
endmodule



module alu(a, b, control, result,zero);

    input [31:0] a, b;
    input [2:0] control;
    output reg [31:0] result;
    output reg zero;
    integer i;
    always @ (*)
    begin
        
        case(control)
        3'b000:begin result=a+b; if(result==0) zero=1; else zero=0; end
        3'b001:begin result=a-b; if(result==0) zero=1; else zero=0; end
        3'b010:begin result=a&b; if(result==0) zero=1; else zero=0; end
        3'b011:begin result=a|b; if(result==0) zero=1; else zero=0; end
        3'b101:begin if(a<b) result=32'b00000000000000000000000000000001; else result=32'b00000000000000000000000000000000; if(result==0) zero=1; else zero<=0; end
        3'b111:begin
                    result = 0;
                    for (i = 0; i < b; i = i + 1) begin
                        result = result >> 1;
                        result[31] = a[31];
                    end
               end
        endcase
    end

    /*    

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

    //shift arithmetişc right
    wire [31:0] sra;
    shift_arithmetic_right srasra(a,b,sra);

    mux_8x1 mu(adder_sum, adder_sum, and1, xor1, 32'b1 ,zero_ext_out, 32'b1, sra, control[0], control[1], control[2],result);
    
    always @(*) begin
    if (result == 32'b0) begin
        zero = 1'b1;
    end else begin
        zero = 1'b0;
    end
end */

endmodule


//  Register File
module regfile(
        addr1, addr2, addr3, data1, data2, data3, clk, wr
    );
    
    // Declare Input Variables
    input clk, wr;
    input [4:0] addr1, addr2, addr3;
    input [31:0] data3;
    
    // Declare Output Variables
    output [31:0] data1, data2;
    
    // Reigsters
    reg [31:0] register[31:0];
    
    
    assign data1 = register[addr1];
    assign data2 = register[addr2];

   integer i;

    always @(posedge clk) begin
        for (i = 0; i<32;i++) begin
            register[i]<=32'h00000000;
        end
        if(wr) begin
            register[addr3] <= data3;
        end
    end
endmodule

//iverilog -o regfile regfile.v
module alu_decoder(alucontrol, op5, aluop, funct3, funct7);

    input [2:0] funct3;
    input [1:0] aluop;
    input funct7, op5;
    output reg [2:0] alucontrol;

    always @(*)
    begin
    case (aluop)

    2'b00 : alucontrol <= 3'b000;
    2'b01 : alucontrol <= 3'b001;
    2'b10 : case({funct3,op5,funct7})
        5'b00000 : alucontrol <= 3'b000; // add
        5'b00001 : alucontrol <= 3'b000; // add
        5'b00010 : alucontrol <= 3'b000; // add

        5'b00011 : alucontrol <= 3'b001; // sub

        5'b01000 : alucontrol <= 3'b101; // slt
        5'b01001 : alucontrol <= 3'b101; // slt
        5'b01010 : alucontrol <= 3'b101; // slt
        5'b01011 : alucontrol <= 3'b101; // slt

        5'b11000 : alucontrol <= 3'b011; // or
        5'b11001 : alucontrol <= 3'b011; // or
        5'b11010 : alucontrol <= 3'b011; // or
        5'b11011 : alucontrol <= 3'b011; // or

        5'b10111 : alucontrol <= 3'b111; //sra


        5'b11100 : alucontrol <= 3'b010; // and
        5'b11101 : alucontrol <= 3'b010; // and
        5'b11110 : alucontrol <= 3'b010; // and
        5'b11111 : alucontrol <= 3'b010; // and


        default : alucontrol <= 3'bxxx;
        endcase
    default : alucontrol <= 3'bxxx;
    endcase
end

endmodule

module main_decoder(branch, jump, resultsrc, memwrite,
                    alusrc, immsrc, regwrite, aluop, op  );

    input [6:0] op;
    output reg memwrite, alusrc, regwrite, branch, jump;
    output reg [1:0] resultsrc, immsrc, aluop;

    always @(*)
    begin
    case(op)

        7'b0000011:begin branch<=0; jump<=0; memwrite<=0; alusrc<=1; regwrite<=1; resultsrc<=2'b01; immsrc<=2'b00; aluop<=2'b00; end
        7'b0100011:begin branch<=0; jump<=0; memwrite<=1; alusrc<=1; regwrite<=0; resultsrc<=2'b01; immsrc<=2'b01; aluop<=2'b00; end
        7'b0110011:begin branch<=0; jump<=0; memwrite<=0; alusrc<=0; regwrite<=1; resultsrc<=2'b00; immsrc<=2'b00; aluop<=2'b10; end
        7'b1100011:begin branch<=1; jump<=0; memwrite<=0; alusrc<=0; regwrite<=0; resultsrc<=2'b00; immsrc<=2'b10; aluop<=2'b01; end
        7'b0010011:begin branch<=0; jump<=0; memwrite<=0; alusrc<=1; regwrite<=1; resultsrc<=2'b00; immsrc<=2'b00; aluop<=2'b10; end
        7'b0000011:begin branch<=0; jump<=1; memwrite<=0; alusrc<=1; regwrite<=1; resultsrc<=2'b10; immsrc<=2'b11; aluop<=2'b00; end

    /*7'b0000011 : begin
                            regwrite <= 1'b1;
                            immsrc <= 2'b00;
                        alusrc <= 1'b1;
                        memwrite <= 1'b0;
                        resultsrc <= 2'b01;
                        branch <= 1'b0;
                        aluop <= 2'b00;
                        jump <= 1'b0;
                     end  // lw

        7'b0100011 : begin
                        regwrite <= 1'b0;
                        immsrc <= 2'b01;
                        alusrc <= 1'b1;
                        memwrite <= 1'b1;
                        resultsrc <= 2'bxx;
                        branch <= 1'b0;
                        aluop <= 2'b00;
                        jump <= 1'b0;
                     end  // sw

        7'b0110011 : begin
                        regwrite <= 1'b1;
                        immsrc <= 2'bxx;
                        alusrc <= 1'b0;
                        memwrite <= 1'b0;
                        resultsrc <= 2'b00;
                        branch <= 1'b0;
                        aluop <= 2'b10;
                        jump <= 1'b0;
                     end  // r-type

        7'b1110011 : begin
                        regwrite <= 1'b0;
                        immsrc <= 2'b10;
                        alusrc <= 1'b0;
                        memwrite <= 1'b0;
                        resultsrc <= 2'bxx;
                        branch <= 1'b1;
                        aluop <= 2'b01;
                        jump <= 1'b0;
                     end  // beq

        7'b0010011 : begin
                        regwrite <= 1'b1;
                        immsrc <= 2'b00;
                        alusrc <= 1'b1;
                        memwrite <= 1'b0;
                        resultsrc <= 2'b00;
                        branch <= 1'b0;
                        aluop <= 2'b10;
                        jump <= 1'b0;
                     end  // i-type

        7'b1101111 : begin
                        regwrite <= 1'b1;
                        immsrc <= 2'b11;
                        alusrc <= 1'bx;
                        memwrite <= 1'b0;
                        resultsrc <= 2'b10;
                        branch <= 1'b0;
                        aluop <= 2'bxx;
                        jump <= 1'b1;
                     end  // jal */

endcase
end

endmodule

module control_unit( pcsrc, resultsrc, memwrite,alucontrol,alusrc,
                            immsrc,regwrite,op,funct3,funct7,zero);

    input [6:0] op;
    input [2:0] funct3;
    input funct7;
    input zero;
    output pcsrc, memwrite, alusrc, regwrite;
    output [1:0] resultsrc, immsrc;
    output [2:0] alucontrol;

    wire [1:0] aluop;
    wire branch,jump;

    main_decoder main_decoder(
        .branch(branch),
        .jump(jump),
        .resultsrc(resultsrc),
        .memwrite(memwrite),
        .alusrc(alusrc),
        .immsrc(immsrc),
        .regwrite(regwrite),
        .aluop(aluop),
        .op(op)
    );

    wire temp_pc;
    and and1(temp_pc,branch,zero);
    or or1(pcsrc,jump,temp_pc);


    alu_decoder alu_decoder(
        .alucontrol(alucontrol),
        .op5(op[5]),
        .aluop(aluop),
        .funct3(funct3),
        .funct7(funct7)
    );

endmodule
module instruction_memory(out,read_address);
    input [31:0] read_address;
    output [31:0] out;

    reg [31:0] memory[29:0];

    assign out = memory[read_address];

    initial begin

    memory[0] = 32'b000000100000_00000_000_00101_0010011; //addi $t0, $zero, 32 ı type
    memory[1] = 32'b000000010000_00000_000_00110_0010011; //addi $t1, $zero, 16 ı type 
    memory[2] = 32'b0000000_00110_00101_111_00111_0110011; //and $t2, $t0, $t1  r type 
    memory[3] = 32'b0000000_00110_00101_101_00111_0100101; //or $t2, $t0, $t1 r type
    memory[5] = 32'b101011000001_00000_010_00100_0100011; //sw $s0, 4($zero) s type  
    // bunları bi yerden kopyaladım çalışmıyorlar 
    memory[4] = 32'b10101100000010000000000000001000; //lw $t1, 8($zero)
    memory[6] = 32'b00000001000010011000100000100000; //add $s1, $t0, $t1
    memory[7] = 32'b00000001000010011001000000100010; //sub $s2, $t0, $t1
    memory[8] = 32'b00010010001100100000000000001001; //beq $s1, $s2, error0
    memory[9] = 32'b10001100000100010000000000000100; //lw $s1, 4($zero)
    memory[10]= 32'b00110010001100100000000001001000; //andi $s2, $s1, 48
    memory[11] =32'b00010010001100100000000000001001; //beq $s1, $s2, error1
    memory[12] =32'b10001100000100110000000000001000; //lw $s3, 8($zero)
    memory[13] =32'b00010010000100110000000000001010; //beq $s0, $s3, error2
    memory[14] =32'b00000010010100011010000000101010; //slt $s4, $s2, $s1 (Last)
    memory[15] =32'b00010010100000000000000000001111; //beq $s4, $0, EXIT
    memory[16] =32'b00000010001000001001000000100000; //add $s2, $s1, $0
    memory[17] =32'b00001000000000000000000000001110; //j Last
    memory[18] =32'b00100000000010000000000000000000; //addi $t0, $0, 0(error0)
    memory[19] =32'b00100000000010010000000000000000; //addi $t1, $0, 0
    memory[20] =32'b00001000000000000000000000011111; //j EXIT
    memory[21] =32'b00100000000010000000000000000001; //addi $t0, $0, 1(error1)
    memory[22] =32'b00100000000010010000000000000001; //addi $t1, $0, 1
    memory[23] =32'b00001000000000000000000000011111; //j EXIT
    memory[24] =32'b00100000000010000000000000000010; //addi $t0, $0, 2(error2)
    memory[25] =32'b00100000000010010000000000000010; //addi $t1, $0, 2
    memory[26] =32'b00001000000000000000000000011111; //j EXIT
    memory[27] =32'b00100000000010000000000000000011; //addi $t0, $0, 3(error3)
    memory[28] =32'b00100000000010010000000000000011; //addi $t1, $0, 3
    memory[29] =32'b00001000000000000000000000011111; //j EXIT 

    end

endmodule
module p_counter(pc_out,pc_in,clk);

    input clk;
    input [31:0] pc_in;
    output [31:0] pc_out;

    reg [31:0] pc;
    initial pc = 32'h00000000;
    
    always @(posedge clk) begin
        pc<=pc_in;
    end
    
    assign pc_out = pc;

endmodule
module sign_extender( out,in,immsrc
    
    );
    
    input [24:0] in;
    input [1:0] immsrc;
    output reg [31:0] out;


    always @(*) begin
        if(immsrc == 2'b00) begin
            out <= {{20{in[24]}} , in[24:13]};
        end
        else if(immsrc == 2'b01) begin
            out <= {{20{in[24]}} ,in[24:18],in[4:0]};
        end
        else if(immsrc == 2'b10) begin
            out <= {{20{in[24]}} , in[7], in[23:18],in[4:1],1'b0};
        end
        else if(immsrc == 2'b11) begin
            out <= {{12{in[24]}} , in[12:5], in[13], in[23:14],1'b0};
        end
    end

endmodule

module data_memory(out,address,write_data,write_enable,clk);
    input [31:0] address,write_data;
    input write_enable,clk;
    output [31:0] out;
    
    reg [31:0] data_memory[63:0];
    integer i;

    assign out = data_memory[address];
    initial begin
        for(i=0;i<64;i=i+1)
            data_memory[i] = 32'h00000000;
    end

    always @ (posedge clk) begin
        if(write_enable)
            data_memory[address] = write_data;
    end
endmodule



module mux3x1(out,data1, data2,data3,sel);

    input [1:0] sel;
    input [31:0] data1, data2,data3;
    output reg [31:0] out;


    always @(*) begin
    case(sel)
        2'b00: out = data1;
        2'b01: out = data2;
        2'b10: out = data3;
        default: out = 0; 
    endcase
end

endmodule

module processor( clk,Result,Instr,PCSrc);

    input clk;

    // DATAPATH
    wire [31:0] ImmExt;
    wire [31:0] RD1,RD2,SrcB;
    output [31:0] Result;
    wire [31:0] ALUResult;
    wire [31:0] DataMemOut;
    
    // CONTROL UNIT
    wire [1:0] ImmSrc;
    wire [1:0] result_src, imm_src;
    wire mem_write, alu_src, reg_write;
    output PCSrc;
    wire [2:0] alu_control;


    wire [31:0] PCNext,PC,PCPlus4,PCTarget;
    p_counter p_counter_inst (PC,PCNext,clk);

    control_unit contunit( PCSrc,  result_src, mem_write, alu_control, alu_src,
                            imm_src, reg_write, Instr[6:0],Instr[14:12],Instr[30], Zero);


    //INSTRUCTION MEMORY//
    output [31:0] Instr;
    adder PC_PLUS_4(PCPlus4,PC,32'h00000001); // PCPLUS 4 ADDER
    adder PC_TARGET_ADDER(PCTarget,PC,ImmExt);
    mux_2x1_32 PC_MUX(PCNext,PCTarget,PCPlus4,PCSrc);

    regfile regfile1(Instr[19:15],Instr[24:20],Instr[11:7],RD1,RD2,Result,clk,RegWrite);


    sign_extender sign_extender_inst (ImmExt,Instr[31:7],imm_src );

    mux_2x1_32 ALU_MUX(SrcB,ImmExt,RD2,alu_src);


    alu alu1(RD1,SrcB, alu_control, ALUResult,Zero);
    mux3x1 mux3x1_inst(Result,ALUResult,DataMemOut,PCPlus4,result_src);

    instruction_memory instruction_memory1(Instr,PC);


    data_memory data_memory1(DataMemOut,ALUResult,RD2,MemWrite,clk);


endmodule