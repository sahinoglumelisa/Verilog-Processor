`include "processor.v"
module processor_tb;

    reg clk;
    wire [31:0] Result, Instr;

    // Instantiate the processor
    processor processor1(clk,Result,Instr,PCSrc);

    // Clock generation
    initial begin
        clk = 0;
        #5;
        forever #5 clk = ~clk;
    end


    initial begin
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10;
        #10 $finish;
    end


    initial begin 
   $dumpfile("processor_tb.vcd");
   $dumpvars(0,processor_tb); 

    end

endmodule

//iverilog -o processor_tb.vvp processor_tb.v
//vvp processor_tb.vvp
