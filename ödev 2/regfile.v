//  Register File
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

//iverilog -o regfile regfile.v