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