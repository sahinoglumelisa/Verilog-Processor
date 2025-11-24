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