`include "mux_2x1_4bit.v"

module mux_2x1_4bit_tb();

reg [3:0] a, b;
reg s;
wire [3:0] y;
 integer i;
mux_2x1_4bit UUT(
.s(s),
.a(a),
.b(b),
.y(y)

);

initial begin
    for (i = 0; i < 16; i = i + 1) begin
        a = i[3:0];
        b = ~i[3:0]; // Invert b for testing
        s = i[0];
        #10 $display("select=%b a=%b b=%b out=%b", s, a, b, y);
    end

    #10 $finish;
end

initial begin 
   $dumpfile("mux_2x1_4bit_tb.vcd");
   $dumpvars(0,mux_2x1_4bit_tb); 

end

endmodule

//iverilog -o mux_2x1_4bit_tb.vvp mux_2x1_4bit_tb.v
//vvp mux_2x1_4bit_tb.vvp
