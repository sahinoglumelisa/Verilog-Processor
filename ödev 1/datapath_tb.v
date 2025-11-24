`include "datapath.v"
module datapath_tb();

    reg clk, wr, rst;
    reg [1:0] addr1, addr2, addr3;
    reg [31:0] data3, a, b;
    reg [2:0] control;
    wire [31:0] data1, data2, result;

    datapath dp (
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

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        clk = 0; wr = 0; rst = 0; 

        // R0 <- R1 + R2 
        addr1 = 01; addr2 = 10; 
        control = 3'b000; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 00; 
        data3 <= result; 
        #10 wr = 0;
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);
       // R0 = 9abcdeef


        // R1 ← R2 AND R3
        addr1 = 10; addr2 = 11; 
        control = 3'b010; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 01; 
        data3 <= result; 
        #10 wr = 0; 
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);
       // R1 = 00000001

        // R3 ← R2 XOR R0
        addr1 = 10; addr2 = 00; 
        control = 3'b011; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 11; 
        data3 <= result; 
        #10 wr = 0;
        // R3 = 65432110
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);
        

        // R2 ← R1 - R3
        addr1 = 01; addr2 = 11; 
        control = 3'b001; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 10; 
        data3 <= result; 
        #10 wr = 0;
        // R2 = 9abcdef1
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);
        
        
        //----------------------------------------------------------------------------------//
        $display("------------Q2------------");
        // R1 ← 0. subtract the same value

        addr1 = 01; addr2 = 01; 
        control = 3'b001; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 01; 
        data3 <= result;
        #10 wr = 0; 

        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);

        // R0 ← -1 using slt with R3 (65432110) get 1, subtract it from R1
        addr1 = 00; addr2 = 10; 
        control = 3'b101; 
        a <= data1; b<=data2;
        #10 wr = 1; addr3 = 10; 
        data3 <= result;
        #10 wr = 0; 

        //$display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);

        addr1 = 01; addr2 = 10; 
        control = 3'b001; 
        a<=data1; b<=data2;
        #10 wr = 1; addr3 = 00; 
        data3 <= result;
        #10 wr = 0; 
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);

        //R2 ← R1 – 1 sum r1 and r0

        addr1 = 01; addr2 = 00; 
        control = 3'b000; 
        a <= data1; b <= data2;
        #10 wr = 1; addr3 = 10; 
        data3 <= result;
        #10 wr = 0;

        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);


        //R3 ← R0 + 1 subtract r0 from r0
        addr1 = 00; addr2 = 00; 
        control = 3'b001; 
        a <= data1; b <=data2;
        #10 wr = 1; addr3 = 11; 
        data3 <= result; 
        #10 wr = 0;
        
        $display("data1: %h, data2: %h,  result: %h, data3: %h", data1, data2, result, data3);

        
        $finish;
    end

endmodule


//iverilog -o datapath_tb.vvp datapath_tb.v
//vvp datapath_tb.vvp
