`timescale 1ns / 1ps
module tb_full_adder;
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