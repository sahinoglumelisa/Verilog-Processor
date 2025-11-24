module adder(out,a,b);
    output [31:0] out;
    input [31:0] a,b;
    
    assign out = a + b;  
endmodule
module alu_decoder(alu_control,op5,alu_op,funct3,funct7);
    input op5;
    input [1:0] alu_op;
    input [2:0] funct3;
    input funct7;

    output reg [2:0] alu_control;

    wire [1:0] f7op;
    assign f7op = {op5,funct7};

    always @(*)
    begin
        case(alu_op)
            2'b00:begin alu_control<=3'b000; end
            2'b01:begin alu_control<=3'b001; end
            2'b10:begin 
                if(funct3 == 3'b000) begin
                    if(f7op==2'b00 || f7op==2'b01 || f7op==2'b10) begin
                        alu_control<=3'b000;
                    end
                    else begin
                        alu_control<=3'b001;
                    end
                end
                else if(funct3==3'b010) begin
                    alu_control<=3'b101;
                end
                else if(funct3==3'b110) begin
                    alu_control<=3'b011;
                end
                else if(funct3==3'b111) begin
                    alu_control<=3'b010;
                end
            end
        endcase
    end
endmodule
module alu(out,zero,a,b,op);
    input signed [31:0] a,b;
    input signed [2:0] op;
    output reg signed [31:0] out;
    output reg signed zero;
    
    always @ (*)
    begin
        case(op)
        3'b000:begin out=a+b; if(out==0) zero=1; else zero=0; end
        3'b001:begin out=a-b; if(out==0) zero=1; else zero=0; end
        3'b010:begin out=a&b; if(out==0) zero=1; else zero=0; end
        3'b011:begin out=a|b; if(out==0) zero=1; else zero=0; end
        3'b101:begin if($signed(a) < $signed(b)) out=32'b00000000000000000000000000000001; else out=32'b00000000000000000000000000000000; if(out==0) zero=1; else zero<=0;end
        endcase
    end
endmodule
module main_decoder(branch,jump,result_src,mem_write,alu_src,imm_src,reg_write,alu_op,op);
    input [6:0] op;
    output reg branch, jump, mem_write, alu_src, reg_write;
    output reg [1:0] result_src, imm_src,alu_op;

    always @ (*)
    begin
        case(op)
        7'b0000011:begin branch<=0; jump<=0; mem_write<=0; alu_src<=1; reg_write<=1; result_src<=2'b01; imm_src<=2'b00; alu_op<=2'b00; end
        7'b0100011:begin branch<=0; jump<=0; mem_write<=1; alu_src<=1; reg_write<=0; result_src<=2'b01; imm_src<=2'b01; alu_op<=2'b00; end
        7'b0110011:begin branch<=0; jump<=0; mem_write<=0; alu_src<=0; reg_write<=1; result_src<=2'b00; imm_src<=2'b00; alu_op<=2'b10; end
        7'b1100011:begin branch<=1; jump<=0; mem_write<=0; alu_src<=0; reg_write<=0; result_src<=2'b00; imm_src<=2'b10; alu_op<=2'b01; end
        7'b0010011:begin branch<=0; jump<=0; mem_write<=0; alu_src<=1; reg_write<=1; result_src<=2'b00; imm_src<=2'b00; alu_op<=2'b10; end
        7'b1101111:begin branch<=0; jump<=1; mem_write<=0; alu_src<=1; reg_write<=1; result_src<=2'b10; imm_src<=2'b11; alu_op<=2'b00; end
        endcase
    end
endmodule
module control_unit(PCSrc,result_src,mem_write,alu_control,alu_src,imm_src,reg_write,op,funct3,funct7,zero);
    output [1:0] result_src, imm_src;
    output PCSrc,mem_write,alu_src,reg_write;
    output [2:0] alu_control;

    input [6:0] op;
    input [2:0] funct3;
    input funct7;
    input zero;

    wire [1:0] alu_op;
    wire branch,jump;

    main_decoder main_decoder(
        .branch(branch),
        .jump(jump),
        .result_src(result_src),
        .mem_write(mem_write),
        .alu_src(alu_src),
        .imm_src(imm_src),
        .reg_write(reg_write),
        .alu_op(alu_op),
        .op(op)
    );

    wire temp_pc;
    and and1(temp_pc,branch,zero);
    or or1(PCSrc,jump,temp_pc);

    alu_decoder alu_decoder(
        .alu_control(alu_control),
        .op5(op[5]),
        .alu_op(alu_op),
        .funct3(funct3),
        .funct7(funct7)
    );
    
endmodule
module data_memory(out,address,write_data,write_enable,clk);
    input [31:0] address,write_data;
    input write_enable,clk;
    output [31:0] out;
    
    reg [31:0] data_memory[63:0];
    integer i;

    assign out = data_memory[address];
    
    

    initial begin
    data_memory[0] = 32'h00000003;
    data_memory[1] = 32'h00000007;
    data_memory[2] = 32'h00000002;
    data_memory[3] = 32'h00000006;
    data_memory[4] = 32'h00000005;
    data_memory[5] = 32'h00000004;
    data_memory[6] = 32'h00000001;
    data_memory[7] = 32'h000003E8;
    data_memory[8] = 32'h000003E7;
    data_memory[9] = 32'h00000019;
    data_memory[10] = 32'h0000005A;
    data_memory[11] = 32'h00000064;
    data_memory[12] = 32'h0000001E;
    data_memory[13] = 32'h00000014;
    data_memory[14] = 32'h0000000A;
    data_memory[15] = 32'h000000C8;
    data_memory[16] = 32'h00000CE4;
    data_memory[17] = 32'h000000FA;
    data_memory[18] = 32'h0000000C;
    data_memory[19] = 32'h0000004B;

    // COUNT array
    data_memory[20] = 32'h00000011;
    data_memory[21] = 32'h0000000D;
    data_memory[22] = 32'h00000012;
    data_memory[23] = 32'h0000000E;
    data_memory[24] = 32'h0000000F;
    data_memory[25] = 32'h00000010;
    data_memory[26] = 32'h00000013;
    data_memory[27] = 32'h00000001;
    data_memory[28] = 32'h00000002;
    data_memory[29] = 32'h00000009;
    data_memory[30] = 32'h00000006;
    data_memory[31] = 32'h00000005;
    data_memory[32] = 32'h00000008;
    data_memory[33] = 32'h0000000A;
    data_memory[34] = 32'h0000000C;
    data_memory[35] = 32'h00000004;
    data_memory[36] = 32'h00000000;
    data_memory[37] = 32'h00000003;
    data_memory[38] = 32'h0000000B;
    data_memory[39] = 32'h00000007;
        for(i=40;i<64;i=i+1)
            data_memory[i] = 32'h00000000;
    end

    always @ (posedge clk) begin
        if(write_enable)
            data_memory[address] = write_data;
    end
endmodule
module extend(imm_ext,instr,imm_src);
    input [24:0] instr;
    input [1:0] imm_src;
    output reg [31:0] imm_ext;

    always @(*) begin
        if(imm_src == 2'b00) begin
            imm_ext <= {{20{instr[24]}} , instr[24:13]};
        end
        else if(imm_src == 2'b01) begin
            imm_ext <= {{20{instr[24]}} ,instr[24:18],instr[4:0]};
        end
        else if(imm_src == 2'b10) begin
            imm_ext <= {{20{instr[24]}} , instr[0], instr[23:18],instr[4:1],1'b0};
        end
        else if(imm_src == 2'b11) begin
            imm_ext <= {{12{instr[24]}} , instr[12:5], instr[13], instr[23:14],1'b0};
        end
    end

endmodule
module instruction_memory(out,read_address);
    input [31:0] read_address;
    output [31:0] out;
    
    reg[31:0] memory [63:0];

    assign out = memory[read_address];
    integer k;
    initial begin
    //adresleri tutan değerler 
    memory[0] = 32'b00000000000000000000001010010011; //addi t0,zero,0            arrayın başının adresi                  
    memory[1] = 32'b00000001010000000000001100010011; //addi t1,zero,20           countun başının adresi                  
    memory[2] = 32'b00000010100000000000001110010011; //addi t2,zero,40           resultun başının adresi                 
    memory[3] = 32'b00000000000000000000111000010011; //addi t3,zero,0            i = 0                                   
    memory[4] = 32'b00000001010000000000010000010011; // addi s0,zero,20  20      20                                      

    //loop
    memory[5] = 32'b00000000100011100000010101100011; // beq t3 s0 10             eşitse 10 aşağı                         
    memory[6] = 32'b00000000000000110010111010000011; //lw t4, 0(t1)              load count[i]                           
    memory[7] = 32'b00000000000000101010111100000011; //lw t5, 0(t0)              load arr[i]                             
    memory[8] = 32'b00000001110100111000111110110011; //add t6, t2, t4            count[i]'deki değer + resultun adresi   
    memory[9] = 32'b00000001111011111010000000100011; //sw t5, 0(t6)              değeri kaydediyorum                     
    memory[10] = 32'b00000000000100101000001010010011; //addi t0, t0, 1            array göstergecini arttır              
    memory[11] = 32'b00000000000100110000001100010011; //addi t1, t1, 1           count göstergecini arttır               
    memory[12] = 32'b00000000000111100000111000010011; //addi t3, t3, 1           i'yi arttır                             
    memory[13] = 32'b11111111100111111111000011101111; //jal ra -8                 jump                                  
                   
    memory[15] = 32'b00000000000000000000111000010011; // addi t3 zero 0          i = 0                                   
    //print  
    memory[17] = 32'b00000000100011100000011001100011;  // beq t3 s0 10             eşitse 10 aşağı                       
    memory[18] = 32'b00000001110010010000101000110011; //  add  s4 s2 t3              s4 = 40 + i                         
    memory[19] = 32'b00000010100011100010100110000011; // lw s3 0(s4)            result load                             
    memory[20] = 32'b00000000000111100000111000010011; // addi t3, t3, 1          i'yi arttır                             
    memory[21] = 32'b11111111110111111111000011101111; //jal ra -4                 jump                                   


        for (k = 23; k<64; k++ ) begin
            memory[k] = 32'h00000000;
        end
    end

endmodule
module mux_2x1_32(out,a,b,select);
    input [31:0] a,b;
    input select;
    output [31:0] out;
    
    assign out = select ? a : b;
endmodule
module mux_4x1_32(out,D0,D1,D2,select);
    input [31:0] D0,D1,D2;
    input [1:0] select;
    output [31:0] out;

    assign out = (select == 2'b00) ? D0 : 
                 (select == 2'b01) ? D1 : 
                 (select == 2'b10) ? D2 : 32'h00000000;

endmodule
module program_counter(out,in,clk);
    input [31:0] in;
    input clk;
    output [31:0] out;
    
    reg [31:0] pc;
    

    initial pc = 32'h00000000;
    
    always @(posedge clk) begin
        pc<=in;
    end
    
    assign out = pc;
endmodule
`define WORD_SIZE 32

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

    // ARR INITIALIZE
    integer i;
    initial begin
        for(i=0;i<32;i=i+1) begin
            register[i] = 32'h00000000;
        end
    end
    

    always @(posedge clk) begin
        if(wr) begin
            register[addr3] <= data3;
        end
    end
endmodule
module processor(clk,ALUResult,Result,Instr,PCSrc,PCPlus4,PCTarget,PCNext,PC,RD1,RD2,SrcB,DataMemOut,reg_write,Zero);
    input clk;
    // VARIABLES OF DATAPATH
    wire [31:0] ImmExt;
    output [31:0] RD1,RD2,SrcB;
    output [31:0] Result;
    output [31:0] ALUResult;
    output [31:0] DataMemOut;
    output Zero;
    //

    // VARIABLES OF CONTROL UNIT
    wire [1:0] ImmSrc;
    wire [1:0] result_src, imm_src;
    wire mem_write,alu_src;
    output reg_write;
    output PCSrc;
    wire [2:0] alu_control;

    //
    output [31:0] PCNext,PC;
    output [31:0] PCTarget,PCPlus4;
    program_counter program_counter1(PC,PCNext,clk);
    //

    //CONTROL UNIT//
    control_unit control_unit1(PCSrc,result_src,mem_write,alu_control,alu_src,imm_src,reg_write,Instr[6:0],Instr[14:12],Instr[30],Zero);
    //

    //INSTRUCTION MEMORY//
    output [31:0] Instr;
    adder PC_PLUS_4(PCPlus4,PC,32'h00000001); // PCPLUS 4 ADDER
    adder PC_TARGET_ADDER(PCTarget,PC,ImmExt);
    mux_2x1_32 PC_MUX(PCNext,PCTarget,PCPlus4,PCSrc);
    //
    //
    regfile regfile1(Instr[19:15],Instr[24:20],Instr[11:7],RD1,RD2,Result,clk,reg_write);
    extend extend1(ImmExt,Instr[31:7],imm_src);
    mux_2x1_32 ALU_MUX(SrcB,ImmExt,RD2,alu_src);
    alu alu1(ALUResult,Zero,RD1,SrcB,alu_control);
    mux_4x1_32 Result_MUX(Result,ALUResult,DataMemOut,PCPlus4,result_src);
    //

    //DATA MEMORY//
    instruction_memory instruction_memory1(Instr,PC);
    data_memory data_memory1(DataMemOut,ALUResult,RD2,mem_write,clk);
    //
endmodule


