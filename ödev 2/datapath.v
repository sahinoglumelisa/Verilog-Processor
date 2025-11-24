`include "alu.v"
`include "regfile.v"

module datapath(
    input clk, wr, rst,
    input [4:0] addr1, addr2, addr3,
    input [31:0] data3,
    input [31:0] a, b,
    input [2:0] control,
    output [31:0] data1, data2, result
);

regfile rf (
                .clk(clk),
                .wr(wr),
                .addr1(addr1),
                .addr2(addr2),
                .addr3(addr3),
                .data1(data1),
                .data2(data2),
                .data3(data3)
);

alu alu_inst(
    .a(a),
    .b(b),
    .control(control),
    .result(result)
);

endmodule
