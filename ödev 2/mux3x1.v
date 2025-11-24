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