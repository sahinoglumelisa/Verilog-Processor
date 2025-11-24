`include "sign_extender.v"
module sign_ext_tb;

    reg [24:0] in;
    reg immsrc;
    wire [31:0] out;

    sign_extender dut (
        .in(in),
        .immsrc(immsrc),
        .out(out)
    );

    initial begin
        in = 25'b1100000000000000000000000; // Example input with sign bit set
        immsrc = 1; // Enable sign extension
        #10; // Wait a few simulation steps
        $display("Output: %b", out); // Display the output
        in = 25'b0100000000000000000000000; // Example input with sign bit clear
        #10; // Wait a few simulation steps
        $display("Output: %b", out); // Display the output
        // Add more test cases as needed
        $finish; // Finish the simulation
    end

    initial begin 
   $dumpfile("sign_ext_tb.vcd");
   $dumpvars(0,sign_ext_tb); 

    end

endmodule

//iverilog -o sign_ext_tb.vvp sign_ext_tb.v
//vvp sign_ext_tb.vvp
