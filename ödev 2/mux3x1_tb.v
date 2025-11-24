`include "mux3x1.v"
module mux3x1_tb;

    reg [1:0] sel;
    reg [31:0] data1, data2, data3;
    wire [31:0] out;

    mux3x1 dut (
        .sel(sel),
        .data1(data1),
        .data2(data2),
        .data3(data3),
        .out(out)
    );

    initial begin
        // Test case 1: sel = 00, expect data1
        sel = 2'b00;
        data1 = 32'hAAAAAAAA;
        data2 = 32'hBBBBBBBB;
        data3 = 32'hCCCCCCCC;
        #10;
        
        // Test case 2: sel = 01, expect data2
        sel = 2'b01;
        #10;
        
        // Test case 3: sel = 10, expect data3
        sel = 2'b10;
        #10;
        
        // Test case 4: sel = 11, expect 0 (default)
        sel = 2'b11;
        #10;
        
        $finish;
    end

    initial begin 
   $dumpfile("mux3x1_tb.vcd");
   $dumpvars(0,mux3x1_tb); 

    end

endmodule

//iverilog -o mux3x1_tb.vvp mux3x1_tb.v
//vvp mux3x1_tb.vvp
