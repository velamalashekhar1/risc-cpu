module adder_4( input [3:0]a,b ,
input cin,
output [3:0] sum,
output cout);
wire c1,c2,c3;
full_adder f1(.a(a[0]),.b(b[0]),.cin(cin),.sum(sum[0]),.cout(c1));
full_adder f2(.a(a[1]),.b(b[1]),.cin(c1),.sum(sum[1]),.cout(c2));
full_adder f3(.a(a[2]),.b(b[2]),.cin(c2),.sum(sum[2]),.cout(c3));
full_adder f4(.a(a[3]),.b(b[3]),.cin(c3),.sum(sum[3]),.cout(cout));
endmodule
module tb_adder4;
  reg [3:0] a, b;
  reg cin;
  wire [3:0] sum;
  wire cout;
  integer i, errors;

  adder_4 dut(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

  initial begin
    errors = 0;
    for (i = 0; i < 512; i = i + 1) begin
      {cin, a, b} = i;
      #10;
      if ({cout, sum} !== a + b + cin) begin
        errors = errors + 1;
        $display("ERROR: a=%0d b=%0d cin=%0d got %0d", a, b, cin, {cout, sum});
      end
    end
    if (errors == 0) $display("All 512 tests passed");
    $finish;
  end
endmodule
module full_adder(input a, b, cin, output sum, cout);
  wire s1, c1, c2;

  half_adder ha1(.a(a),   .b(b),  .sum(s1),  .carry(c1));
  half_adder ha2(.a(s1),  .b(cin), .sum(sum), .carry(c2));

  assign cout = c1 | c2;   // carry out if either half adder produced one
endmodule
module half_adder(
    input a,b,
    output sum,carry
);
assign sum = a^b;
assign carry = a&b;
endmodule
