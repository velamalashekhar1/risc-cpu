module full_adder(input a, b, cin, output sum, cout);
  wire s1, c1, c2;

  half_adder ha1(.a(a),   .b(b),  .sum(s1),  .carry(c1));
  half_adder ha2(.a(s1),  .b(cin), .sum(sum), .carry(c2));

  assign cout = c1 | c2;   // carry out if either half adder produced one
endmodule
`timescale 1ns / 1ps
module tb;
  reg a, b, cin;
  wire sum, cout;
  integer i;

  full_adder uut(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

  initial begin
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, cin} = i;   // all 8 input combinations
      #10;
      $display("a=%b b=%b cin=%b  sum=%b cout=%b", a, b, cin, sum, cout);
    end
    $finish;
  end
endmodule