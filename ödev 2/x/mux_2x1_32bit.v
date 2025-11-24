`include "mux_2x1_4bit.v"

module mux_2x1_32bit (s,a,b,y); 
    input [31:0] a, b;
    input s; 
    output [31:0] y;
    
    mux_2x1_4bit mux1(s, a[3:0], b[3:0], y[3:0]);
    mux_2x1_4bit mux2(s, a[7:4], b[7:4], y[7:4]);
    mux_2x1_4bit mux3(s, a[11:8], b[11:8], y[11:8]);
    mux_2x1_4bit mux4(s, a[15:12], b[15:12], y[15:12]);
    mux_2x1_4bit mux5(s, a[19:16], b[19:16], y[19:16]);
    mux_2x1_4bit mux6(s, a[23:20], b[23:20], y[23:20]);
    mux_2x1_4bit mux7(s, a[27:24], b[27:24], y[27:24]);
    mux_2x1_4bit mux8(s, a[31:28], b[31:28], y[31:28]);
endmodule

