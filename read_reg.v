module read_reg(
    input [3:0] r0,r1,r2,r3,r4,r5,r6,r7,
    input [2:0] sel,
    output [3:0] y
);
mux_8x1 bit0(.in({r7[0], r6[0], r5[0], r4[0], r3[0], r2[0], r1[0], r0[0]}),
             .sel(sel), .y(y[0]));
             mux_8x1 bit1(.in({r7[1], r6[1], r5[1], r4[1], r3[1], r2[1], r1[1], r0[1]}),
             .sel(sel), .y(y[1]));
             mux_8x1 bit2(.in({r7[2], r6[2], r5[2], r4[2], r3[2], r2[2], r1[2], r0[2]}),
             .sel(sel), .y(y[2]));
             mux_8x1 bit3(.in({r7[3], r6[3], r5[3], r4[3], r3[3], r2[3], r1[3], r0[3]}),
             .sel(sel), .y(y[3]));
endmodule
module tb_read_reg;
    reg [3:0] r0, r1, r2, r3, r4, r5, r6, r7;
    reg [2:0] sel;
    wire [3:0] y;
    reg [3:0] expected;
    integer i, error;

    read_reg dut(.r0(r0), .r1(r1), .r2(r2), .r3(r3),
                 .r4(r4), .r5(r5), .r6(r6), .r7(r7),
                 .sel(sel), .y(y));

    initial begin
        error = 0;
        r0 = 4'd0; r1 = 4'd1; r2 = 4'd2; r3 = 4'd3;
        r4 = 4'd4; r5 = 4'd5; r6 = 4'd6; r7 = 4'd7;

        for (i = 0; i < 8; i = i + 1) begin
            sel = i;
            #10;
            case (sel)
                3'd0: expected = r0;
                3'd1: expected = r1;
                3'd2: expected = r2;
                3'd3: expected = r3;
                3'd4: expected = r4;
                3'd5: expected = r5;
                3'd6: expected = r6;
                3'd7: expected = r7;
            endcase
            if (y !== expected) begin
                error = error + 1;
                $display("error: sel=%0d y=%0d expected=%0d", sel, y, expected);
            end
        end

        if (error == 0) $display("all test passed");
        else $display("%0d tests failed", error);
        $finish;
    end
endmodule