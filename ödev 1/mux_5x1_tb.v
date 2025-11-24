`include "mux_5x1.v"

module mux_5x1_tb();
 
reg [31:0] D0, D1, D2, D3, D4;
reg s0, s1,s2;
wire [31:0] y;

mux_8x1 mu(D0, D1, D2, D3, D4,s0,s1,s2,y);

initial begin 

    D0 = 32'b10000000000000000000000000000000;
    D1 = 32'b00000000000000000000000000001100;
    D2 = 32'b10110000000000000000000000000000;
    D3 = 32'b00000000000000000011100000000000;
    D4 = 32'b00001110000000000000000000000000;
    s0 = 1'b0; s1 = 1'b0; s2 = 1'b0;     //D0
    #40 $display("s = %b, y = %b", {s2, s1, s0}, y);
    s0 = 1'b1; s1 = 1'b0; s2 = 1'b0;       //D1
    #40 $display("s = %b, y = %b", {s2, s1, s0}, y);
    s0 = 1'b0; s1 = 1'b1; s2 = 1'b0;      //D2
    #40 $display("s = %b, y = %b", {s2, s1, s0}, y);
    s0 = 1'b1; s1 = 1'b1; s2 = 1'b0;      //D3
    #40 $display("s = %b, y = %b", {s2, s1, s0}, y);
    s0 = 1'b0; s1 = 1'b0; s2 = 1'b1;      //D4

    $finish;
end

initial begin 
   $dumpfile("mux_5x1_tb.vcd");
   $dumpvars(0,mux_5x1_tb); 

end

endmodule

//iverilog -o mux_5x1_tb.vvp mux_5x1_tb.v
//vvp mux_5x1_tb.vvp
