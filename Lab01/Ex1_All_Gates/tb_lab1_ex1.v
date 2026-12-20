`timescale 1ns/1ps
module tb_lab1_ex1;
    reg a, b;
    wire [6:0] df, bh, gl;
    reg [6:0] expected;
    allgate_DF U0(a, b, df[0], df[1], df[2], df[3], df[4], df[5], df[6]);
    allgate_BH U1(a, b, bh[0], bh[1], bh[2], bh[3], bh[4], bh[5], bh[6]);
    allgate_GL U2(a, b, gl[0], gl[1], gl[2], gl[3], gl[4], gl[5], gl[6]);
    integer i;
    integer errors = 0;
    initial begin
        for (i = 0; i < 4; i = i + 1) begin
            {a,b} = i;
            #10;
            expected = {~(a ^ b), a ^ b, ~(a | b), ~(a & b), ~a, a | b, a & b};
            if (df !== expected || bh !== expected || gl !== expected) begin
                errors = errors + 1;
                $display("Mismatch at vector %0d", i);
            end
        end
        if (errors == 0) $display("PASS Ex1");
        else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
