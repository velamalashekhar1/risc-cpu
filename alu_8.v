module alu_8(
    input [3:0] a,b,
    input [1:0] op,
    output  reg [3:0] q
);
always@(*)
    case (op)
    2'b00 : q= a + b;
    2'b01 : q= a - b;
    2'b10 : q= a & b;
    2'b11 : q= a | b;
    endcase

endmodule
module alu_test;
reg [3:0] a;
reg [3:0]b;
reg [1:0] op;
wire [3:0]q;
integer i,j,error;
reg [3:0] expected;
alu_8 dut(.a(a),.b(b),.op(op),.q(q));
initial begin
    error =0;
    for(i=0;i<256;i=i+1)
          for(j= 0;j<4;j=j+1)begin
          {a,b} =i;
          op=j;
          #10;
    case (op)
                        2'b00: expected = a + b;
                        2'b01: expected = a - b;
                        2'b10: expected = a & b;
                        2'b11: expected = a | b;
                    endcase
                
                    if (q !== expected) begin
                        error = error + 1;
                        $display("error: op=%b a=%0d b=%0d q=%0d expected=%0d",
                                 op, a, b, q, expected);
                    end
                end
          
        if (error == 0) $display("all test passed");
        else $display("%0d tests failed", error);
        $finish;
  end
endmodule