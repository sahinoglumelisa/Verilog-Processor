
module xnor3(input a, input b, input c, output xnor_out);

  wire z,notz,not2;
  and a1(z,a,b);
  not n1(notz,z);
  and a2(not2, notz , c);
  not n2(xnor_out,not2);
  //assign xnor_out = ~(a ^ b) ^ c; // XNOR operation

endmodule