module counter_6(
    input clk,rst,
    output reg [3:0] count
);
always@(posedge clk or posedge rst)
begin
    if(rst == 1)
    begin
        count <= 4'b0000;
    end
    else if(count == 4'b1111)
    begin
        count <= 4'b0000;
    end
    else
    begin
        count <= count + 1;
    end
end
endmodule
module counter_test;
wire [3:0] count;
reg clk,rst;
integer i,error,expected;
counter_6 dut(.count(count),.clk(clk),.rst(rst));
always #5 clk = ~clk;
initial begin
    clk = 0; rst =1;
expected = 0;
error =0;
#10 rst = 0;
for(i = 0;i<20;i=i+1)
begin

@(posedge clk) #1;
expected = (expected +1)%16; 
if(count !== expected)
begin
    error = error +1;
    $display("error : count = %b expected = %b", count, expected);
end
end
if(error == 0)
    $display("all test pass");
$finish;

end
endmodule