`include "datapath.v"

module datapath_tb;

    // Inputs
    reg clk, wr, rst;
    reg [4:0] addr1, addr2, addr3;
    reg [31:0] data3, a, b;
    reg [2:0] control;

    // Outputs
    wire [31:0] data1, data2, result;

    // Instantiate the Unit Under Test (UUT)
    datapath uut (
        .clk(clk),
        .wr(wr),
        .rst(rst),
        .addr1(addr1),
        .addr2(addr2),
        .addr3(addr3),
        .data3(data3),
        .a(a),
        .b(b),
        .control(control),
        .data1(data1),
        .data2(data2),
        .result(result)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Initialize inputs
    initial begin
        clk = 0;
        wr = 0;
        rst = 0;
        addr1 = 2;
        addr2 = 3;
        addr3 = 1;
        data3 = 32'hABCDEF00;
        a = 32'h12345678;
        b = 32'h87654321;
        control = 3'b000;

        // Enable write
        #20 wr = 1;
        // Disable write
        #20 wr = 0;
        // Reset
        #20 rst = 1;
        #20 rst = 0;

        $display("Initial values: data1 = %h, data2 = %h, result = %h", data1, data2, result);

        // End simulation
        #100 $finish;
    end

    initial begin 
        $dumpfile("datapath_tb.vcd");
        $dumpvars(0, datapath_tb); 
    end

endmodule

//iverilog -o datapath_tb.vvp datapath_tb.v
//vvp datapath_tb.vvp