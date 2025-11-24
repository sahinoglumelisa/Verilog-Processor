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