`include "mux_2x1_32bit.v"

module mux_2x1_32bit_tb();

reg [31:0] a, b;
reg s;
wire [31:0] y;
integer i;
mux_2x1_32bit UUT(
.s(s),
.a(a),
.b(b),
.y(y)

);

initial begin
    for (i = 0; i < 32; i = i + 1) begin
        a = i[31:0];
        b = ~i[31:0]; // Invert b for testing
        s = i[0];
        #20 $display("select=%b a=%b b=%b out=%b", s, a, b, y);
    end

    #10 $finish;
end

initial begin 
   $dumpfile("mux_2x1_32bit_tb.vcd");
   $dumpvars(0,mux_2x1_32bit_tb); 

end

endmodule

//iverilog -o mux_2x1_32bit_tb.vvp mux_2x1_32bit_tb.v
//vvp mux_2x1_32bit_tb.vvp
