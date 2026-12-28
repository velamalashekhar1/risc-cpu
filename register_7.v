module register_7(
    input clk,load,
    input [3:0] d,
    output reg [3:0] q
);
always@(posedge clk )
begin
    if(load == 1)
    begin
        q <= d;
    end
    else if(load ==0)
    begin
        q <= q;
    end

end
endmodule
module register_test;
reg [3:0] d;
reg clk,load;
wire [3:0] q;
integer i,error;
register_7 dut(.clk(clk),.load(load),.d(d),.q(q));
always #5 clk = ~clk;
initial begin
    clk = 0;
    error =0;
    
load =1;
d=5;
@(posedge clk ) #1;
if(q!==d)
begin
    error = error+1;
    $display("error : q =%b d=%b",q,d);
end
load =0;
d=9;
@(posedge clk ) #1;
if(q!==5)
begin
    error =error +1;
  $display("hold error: q=%0d", q);
end

if (error ==0)
begin
    $display("all pass");
    
end
   $finish; 
end
endmodule