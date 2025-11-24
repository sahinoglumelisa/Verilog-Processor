`include "data_memory.v"
module data_memory_tb;

    reg [31:0] aluresult, wd;
    reg clk, we;

    wire [31:0] rd;

    data_memory dut (
        .aluresult(aluresult),
        .wd(wd),
        .rd(rd),
        .clk(clk),
        .we(we)
    );


    always #5 clk = ~clk;


    initial begin
        // Set initial values
        clk = 0;
        we = 1;
        aluresult = 2;
        wd = 32'hABCDEFFF;

        // Display initial values
        $display("Initial values: clk=%d, we=%d, adress=%d, wd=%h, rd=%h", clk, we, aluresult, wd, rd);

        // Wait for 10 time units
        #10;

        // Display values after 10 time units
        $display("After 10 time units: clk=%d, we=%d, adress=%d, wd=%h, rd=%h", clk, we, aluresult, wd, rd);

        // Disable write (we = 0)
        we = 0;
        
        // Wait for another 10 time units
        #10;
        wd = 32'h01010101;
        // Display values after another 10 time units
        $display("After 20 time units: clk=%d, we=%d, adress=%d, wd=%h, rd=%h", clk, we, aluresult, wd, rd);
        
        // Change aluresult
        aluresult = 4;
        
        // Wait for another 10 time units
        #10;
        
        // Display values after another 10 time units
        $display("After 30 time units: clk=%d, we=%d, adress=%d, wd=%h, rd=%h", clk, we, aluresult, wd, rd);
        
        // End simulation
        $finish;
    end

    initial begin 
   $dumpfile("data_memory_tb.vcd");
   $dumpvars(0,data_memory_tb); 

    end

endmodule

//iverilog -o data_memory_tb.vvp data_memory_tb.v
//vvp data_memory_tb.vvp
