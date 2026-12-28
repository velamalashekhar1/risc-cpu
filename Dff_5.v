module Dff_5(
    input D,clk,rst,
    output reg Q
);
always@(posedge clk or posedge rst)
begin
    if(rst==1)
    begin
        Q= 0;
    end
    else
    begin
        Q= D;
    end
end
endmodule
module Dff_test;
reg D,clk,rst;
wire Q;
integer i,error;
Dff_5 dut(.D(D),.Q(Q),.clk(clk),.rst(rst));
always #5 clk = ~clk;
initial begin
    error = 0;
    clk =0;rst=1;D=0;
    #10;rst=0;
    for(i =0;i<2;i=i+1)
    begin
        {D}=i;
        @(posedge clk);#1;
        if(Q !==D)
        begin
            error = error+1;
            $display("errors: D = %b Q= %b",D,Q);
        end
    end
    if(error == 0)
    begin
        $display("all test passed");
    end
        $finish;
    end
endmodule