`define WORD_SIZE 32
`include "regfile.v"
module regfile_tb;

    // Inputs
    reg clk, wr;
    reg [4:0] addr1, addr2, addr3;
    reg [`WORD_SIZE-1:0] data3;
    
    // Outputs
    wire [`WORD_SIZE-1:0] data1, data2;
    
    // Instantiate the Unit Under Test (UUT)
    regfile uut (
        .clk(clk),
        .wr(wr),
        .addr1(addr1),
        .addr2(addr2),
        .addr3(addr3),
        .data1(data1),
        .data2(data2),
        .data3(data3)
    );

    // Clock generation
    always #5 clk = ~clk;
    // Initialize inputs
    initial begin
        clk = 0;
        wr = 0;
        addr1 = 2;
        addr2 = 3;
        addr3 = 1;
        data3 = 32'hABCDEF00;
        
        // Enable write
        #20 wr = 1;
        // Disable write
        #20 wr = 0;

        $display("Initial values: data1 = %h, data2 = %h, data3 = %h", data1, data2, data3);

        // End simulation
        #100 $finish;
    end

endmodule

//iverilog -o regfile_tb.vvp regfile_tb.v
//vvp regfile_tb.vvp
