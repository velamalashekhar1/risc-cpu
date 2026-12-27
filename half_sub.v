module half_adder(
    input a,b,
    output sum,carry
);
assign sum = a^b;
assign carry = a&b;
endmodule
`timescale 1ns/1ps
module test;
reg a,b;
wire sum ,carry;
half_adder h1(
    .a(a),.b(b),.sum(sum),.carry(carry)
);
initial begin
$dumpfile("half_adder.vcd");
$dumpvars(0,test);
$monitor("Time = %0t | a= %b b= %b | sum =%b carry =%b", $time,a,b,sum,carry);
 a= 0; b=0;#10;
 a= 0; b=1;#10;
 a= 1; b=0;#10;
 a= 1; b=1;#10;
$finish;

end
endmodule