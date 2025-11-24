
`include "instruction_memory.v"

module instruction_memory_tb;


    reg [31:0] adress;

    wire [31:0] rd;

    instruction_memory dut (
        .adress(adress),
        .rd(rd)
    );


    initial begin

        adress = 0;
        #10;
        $display("Memory at address %d contains %h", adress, rd);
        adress = 4;
        #10;
        $display("Memory at address %d contains %h", adress, rd);

        #10 $finish;
    end

    // Dump variables for waveform tracing
    initial begin 
        $dumpfile("instruction_memory_tb.vcd");
        $dumpvars(0, instruction_memory_tb);
    end

endmodule

//iverilog -o instruction_memory_tb.vvp instruction_memory_tb.v
//vvp instruction_memory_tb.vvp
