module mux2_4(
    input a,b,sel,
    output y
);
assign y = sel ? b :a;
endmodule
module mux_8x1(
    input [7:0] in,
    input [2:0] sel,
    output y
);
wire l1_1,l1_2,l1_3,l1_4,l2_1,l2_2,l3_1;
//level 1

mux2_4 mux1(.a(in[0]),.b(in[1]),.sel(sel[0]),.y(l1_1));
mux2_4 mu2(.a(in[2]),.b(in[3]),.sel(sel[0]),.y(l1_2));

mux2_4 mux3(.a(in[4]),.b(in[5]),.sel(sel[0]),.y(l1_3));

mux2_4 mux4(.a(in[6]),.b(in[7]),.sel(sel[0]),.y(l1_4)); 

 mux2_4 mux5(.a(l1_1),.b(l1_2),.sel(sel[1]),.y(l2_1));
mux2_4 mux6(.a(l1_3),.b(l1_4),.sel(sel[1]),.y(l2_2));



mux2_4 mux7(.a(l2_1),.b(l2_2),.sel(sel[2]),.y(y));
endmodule
module mux8_test;
reg [7:0] in;
reg [2:0] sel;
wire y;
integer i,j,error;
mux_8x1 dut(.in(in),.sel(sel),.y(y));
initial begin
    error =0;
    for(i=0;i<256;i=i+1)
    for(j=0;j<8;j=j+1)
    begin
        in=i;
        sel=j;
        #10;
        if(y!== in[sel])
        begin
            error = error+1;
            $display("error: in = %b sel =%b y= %b", in,sel,y);
        end
    end
    if(error == 0)
    begin
        $display("all pass");
    end
    $finish;
end
endmodule


