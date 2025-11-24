`include "mux_2x1_1bit.v"

module mux_2x1_1bit_tb();

reg a,b,s;
wire y;

mux_2x1_1bit UUT(
.s(s),
.a(a),
.b(b),
.y(y)

);

initial begin 
    s=0;a=0;b=0;
    #10 $display("select=%b a=%b b=%b out=%b",s,a,b,y);
     s=0;a=0;b=1;
    #10 $display("select=%b a=%b b=%b out=%b",s,a,b,y);
     s=0;a=1;b=0;
    #10 $display("select=%b a=%b b=%b out=%b",s,a,b,y);
     s=0;a=1;b=1;
    #10 $display("select=%b a=%b b=%b out=%b",s,a,b,y);
     s=1;a=0;b=0;
    #10 $display("select=%b a=%b b=%b out=%b",s,a,b,y);
     s=1;a=0;b=1;
    #10 $display("select=%b a=%b b=%b out=%b",s,a,b,y);
     s=1;a=1;b=0;
    #10 $display("select=%b a=%b b=%b out=%b",s,a,b,y);
     s=1;a=1;b=1;
    #10 $display("select=%b a=%b b=%b out=%b",s,a,b,y);
    #10 $finish;
end

initial begin 
   $dumpfile("mux_2x1_1bit_tb.vcd");
   $dumpvars(0,mux_2x1_1bit_tb); 

end

endmodule

//iverilog -o mux_2x1_1bit_tb.vvp mux_2x1_1bit_tb.v
//vvp mux_2x1_1bit_tb.vvp