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
    output [31:0] result;
    output reg zero;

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

 /*module mux_8x1(d0,d1,d2,d3,d4,d5,d6,d7,s0,s1,s2,y);
    );*/
        mux_8x1 mu(adder_sum, adder_sum, and1, xor1, 32'b1 ,zero_ext_out, 32'b1, sra, control[0], control[1], control[2],result);
        
        always @(*) begin
        if (result == 32'b0) begin
            zero = 1'b1;
        end else begin
            zero = 1'b0;
        end
end

endmodule

module regfile(
        clk, wr, addr1, addr2, addr3, data1, data2, data3
    );
    
    // Declare Input Variables
    input clk;
    input wr;
    input [4:0] addr1, addr2, addr3;
    input [31:0] data3;
    
    // Declare Output Variables
    output [31:0] data1, data2;
    
    // Reigsters
    reg [31:0] register[31:0];


    integer i;
    initial begin
    for (i = 0; i < 32; i = i + 1) begin
        register[i] = 32'h00000000;
    end
    register[32'h00000000] = 32'h00000000;
    register[32'h00000001] = 32'h00000000;
    end

    assign data1 = register[addr1];
    assign data2 = register[addr2];
   
    always @(posedge clk) begin
        if(wr) begin
            register[addr3] <= data3;
        end
    end
endmodule

module alu_decoder(
    input [2:0] funct3,
    input [1:0] aluop,
    input funct7, op5,
    output reg [2:0] alucontrol

    );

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

        5'b101_1_1 : alucontrol <= 3'b111; //sra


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

module main_decoder(
    input [6:0] op,
    output reg memwrite, alusrc, regwrite, branch, jump,
    output reg [1:0] resultsrc, immsrc, aluop
    );


    always @(*)
    begin
    case(op)
    7'b0000011 : begin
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
                     end  // jal

endcase
end

endmodule

module control_unit(
    input [6:0] op,
    input [2:0] funct3,
    input funct7, 
    input zero,

    output pcsrc, memwrite, alusrc, regwrite, branch, jump,
    output [1:0] resultsrc, immsrc,
    output [2:0] alucontrol

    );

    wire [1:0] aluop;

    main_decoder maindec_inst(
        .op(op),
    .memwrite(memwrite),
    .alusrc(alusrc),
    .regwrite(regwrite),
    .branch(branch),
    .jump(jump),
    .resultsrc(resultsrc),
    .immsrc(immsrc),
    .aluop(aluop)
    );


    alu_decoder aludec_inst(
        .funct3(funct3),
        .aluop(aluop),
        .funct7(funct7),
        .op5(op[5]),
        .alucontrol(alucontrol)
    );

    assign pcsrc = ((branch & zero) | jump);


endmodule
module instruction_memory(
    input [31:0] adress,
    output reg [31:0] rd

    );

    reg [31:0] memory[29:0];

    initial begin

    memory[0] = 32'b000000100000_00000_000_00101_0010011; //addi $t0, $zero, 32 ı type             t0 = 32
    memory[1] = 32'b000000010000_00000_000_00110_0010011; //addi $t1, $zero, 16 ı type             t1 = 16
    memory[2] = 32'b0000000_00110_00101_111_00111_0110011; //and $t2, $t0, $t1  r type             t2 = 0  
    memory[3] = 32'b0000000_00110_00101_110_00111_0110011; //or $t2, $t0, $t1 r type               t2 =110000
    memory[5] = 32'b0000000_00100_00000_010_00100_0100011; //sw t2, 4($zero) s type                
    memory[6]=  32'b0000000_00000_01000_000_10000_1100011; //beq s0 zero 0x08 b type
    memory[7]=  32'b000000000100_01001_010_01000_0000011; // lw s0, s1, 0x04  ı type
    memory[8]=  32'b0000000_00111_01001_110_01000_0110011; // or s0  s1 t2    r type
    memory[9]=  32'b0000000_00101_01000_000_01000_0110011;  // add s0 t0 s0   r type
    memory[10]= 32'b0000000011000000000_00001_1101111;    //jal ra  3  j type
    memory[11]= 32'b00000010000001000010010000010011;
    memory[12]= 32'b00000010000000000000010000010011;
    memory[13]= 32'b00000000100001001010000000100011;
    memory[14]= 32'b00000001111101000110101010010011;
    memory[15]= 32'b01000000100010101000101100110011;
    memory[16]= 32'b11111111111110110111101110010011;
    memory[17]= 32'b00000001011000000010010000110011;
    memory[18]= 32'b00000000000001000000000001100011;
    memory[19] =32'b0; 
    memory[20] =32'b0; 
    memory[21] =32'b0; 
    memory[22] =32'b0; 
    memory[23] =32'b0; 
    memory[24] =32'b0; 
    memory[25] =32'b0; 
    memory[26] =32'b0; 
    memory[27] =32'b0;
    memory[28] =32'b0; 
    memory[29] =32'b0;  

    end

    always @(*)
        rd = memory[adress];

endmodule
module p_counter(
    input clk, 
    input [31:0] pc_in, 
    output reg [31:0] pc_out
    );

    initial begin
        pc_out = 32'h00000000;
    end

    always @ (posedge clk)
        pc_out <= pc_in;

endmodule
module sign_extender(
        input [24:0] in,
        input [1:0] immsrc,
        output reg [31:0] out
    );
        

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
module data_memory(
    input [31:0] aluresult, wd, 
    input we, clk,
    
    output [31:0] readdata
    );
  

        // memory
        reg [31:0] memory[255:0];
        integer i;
        initial begin

    memory[0] = 32'h00000011;
    memory[1] = 32'h00000111;
    memory[2] = 32'h00001111;
    memory[3] = 32'h00000011;

            for (i = 4; i < 256; i = i + 1) begin
                memory[i] = 32'h00000000;
            end
    end

    always @(posedge clk) begin
        if (we) begin
            memory[aluresult] <= wd;
        end
    end

    assign readdata = memory[aluresult];


endmodule
module mux3x1(input [1:0] sel,
              input [31:0] data1, data2,data3,
              output reg [31:0] out);

    always @(*) begin
        case(sel)
            2'b00: out = data1;
            2'b01: out = data2;
            2'b10: out = data3;
            default: out = 0; 
        endcase
end

endmodule

module processor(
    input clk, 
    output  [31:0] pc_out, 
    output  [31:0] pc_in, 
    output  [31:0] pcplus4, 
    output  [31:0] pctarget,
    output  [31:0] immext,  
    output  [31:0] srca,srcb, src2,     
    output  [31:0] aluresult,  
    output  zero, alusrc,  
    output  memwrite, 
    output  regwrite, 
    output  [1:0] aluop,
    output  pcsrc, 
    output  [2:0] alucontrol, 
    output  [1:0] resultsrc, immsrc,  
    output  branch, jump,  
    output  [31:0] out, 
    output  cout, 
    output  [31:0] rd, 
    output  [31:0] readdata, 
    output  [31:0] muxout 
);

p_counter p_counter_inst (
    .clk(clk), // ok
    .pc_in(pc_in), 

    .pc_out(pc_out)
);


full_adder_32bit fa_inst2(
    .a(32'b1), 
    .b(pc_out), 
    .cin(1'b0), 
    .sum(pcplus4), 
    .cout(cout) 

);

instruction_memory memory_inst(
    .adress(pc_out), 

    .rd(rd) 
);


control_unit control_unit_inst (
    .op(rd[6:0]),
    .funct3(rd[14:12]),
    .funct7(rd[30]),
    .zero(zero), 

    .pcsrc(pcsrc), 
    .memwrite(memwrite), 
    .alusrc(alusrc), 
    .regwrite(regwrite),
    .branch(branch), 
    .jump(jump), 
    .resultsrc(resultsrc), 
    .immsrc(immsrc), 
    .alucontrol(alucontrol) 
);


regfile rf(
    .clk(clk),  
    .wr(regwrite), 
    .addr1(rd[19:15]),
    .addr2(rd[24:20]),
    .addr3(rd[11:7]),
    
    .data1(srca),
    .data2(src2),
    .data3(muxout)
);

sign_extender sign_extender_inst (
    .in(rd[31:7]), 
    .immsrc(immsrc), 
    .out(immext) 
);

mux_2x1_32bit mux_inst1(
    .s(alusrc), 
    .a(src2), 
    .b(immext), 
    .y(srcb)  
);


alu alu_inst(
    .a(srca),  
    .b(srcb),  
    .control(alucontrol),  

    .result(aluresult),  
    .zero(zero)  
);


data_memory mem_inst(
        .aluresult(aluresult),  
        .wd(src2),  
        .clk(clk), 
        .we(memwrite), 
        .readdata(readdata) 
    );


mux3x1 mux3x1_inst(
        .sel(resultsrc), 
        .data1(aluresult), 
        .data2(readdata), 
        .data3(pcplus4), 
        .out(muxout)
    );


full_adder_32bit fa_inst1(
    .a(immext), 
    .b(pc_out), 
    .cin(1'b0), 
    .sum(pctarget),  
    .cout(cout) 
);

mux_2x1_32bit mux_inst2(
    .s(pcsrc), 
    .a(pcplus4), 
    .b(pctarget), 
    .y(pc_in) 
); 

endmodule