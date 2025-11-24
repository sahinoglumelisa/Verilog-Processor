`include "full_adder_4bit.v"

module full_adder_4bit_tb;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;
    integer i;

    full_adder_4bit add1(a, b, cin, sum, cout);

initial begin


        for (i = 0; i < 16; i = i + 1) begin
            a = i[2:0];  // First 3 bits of i for a
            b = i[2:0];  // First 3 bits of i for b
            cin = i[3];   // Last bit of i for cin
            #1;  // Wait for 1 time unit

            $display("a=%b, b=%b, cin=%b, sum=%b, cout=%b", a, b, cin, sum, cout);
        end

        $finish;


    end
initial begin
        $dumpfile("full_adder_4bit_tb.vcd");
        $dumpvars(0, full_adder_4bit_tb);

end
endmodule
// iverilog -o full_adder_4bit_tb.vvp full_adder_4bit_tb.v
// vvp full_adder_4bit_tb.vvp
