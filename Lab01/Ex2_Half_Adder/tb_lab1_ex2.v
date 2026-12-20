`timescale 1ns/1ps
module tb_lab1_ex2;
    reg a, b;
    wire [1:0] df, bh, gl;
    reg [1:0] expected;
    half_adder_DF U0(a, b, df[0], df[1]);
    half_adder_BH U1(a, b, bh[0], bh[1]);
    half_adder_GL U2(a, b, gl[0], gl[1]);
    integer i;
    integer errors = 0;
    initial begin
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i;
            #10;
            expected = {1'b0,a} + {1'b0,b};
            if (df !== expected || bh !== expected || gl !== expected) begin
                errors = errors + 1;
                $display("Mismatch at vector %0d", i);
            end
        end
        if (errors == 0) $display("PASS Ex2");
        else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
