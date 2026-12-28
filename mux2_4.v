module mux2_4(
    input a,b,sel,
    output y
);
assign y = sel ? b :a;
endmodule
module mux_test_bench;
reg a,b,sel;
wire y;
integer i,error;
mux2_4 dut(.a(a),.b(b),.sel(sel),.y(y));
initial begin
     for(i =0;i<8;i=i+1)
     begin
        {sel,a,b}=i;
        if(y!= (sel ? b :a))
        begin
            error = error+1;
            $display("error : a= %b b= %b sel = %b y=%b", a,b,sel,y);
        end
        else
        $display("all test passed");
        
     end
     $display("a = %b b= %b sel = %b | y = %b",a,b,sel,y);
  $finish;
end
endmodule
