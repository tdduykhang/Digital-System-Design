`timescale 1ns/1ps
module tb_lab1_ex3;
    reg a, b, cin;
    wire [1:0] df, bh, gl, cs, iff;
    reg [1:0] expected;
    full_adder_DF U0(a, b, cin, df[0], df[1]);
    full_adder_BH U1(a, b, cin, bh[0], bh[1]);
    full_adder_GL U2(a, b, cin, gl[0], gl[1]);
    full_adder_CASE U3(a, b, cin, cs[0], cs[1]);
    full_adder_IF U4(a, b, cin, iff[0], iff[1]);
    integer i;
    integer errors = 0;
    initial begin
        for (i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i;
            #10;
            expected = {1'b0,a} + {1'b0,b} + {1'b0,cin};
            if (df !== expected || bh !== expected || gl !== expected || cs !== expected || iff !== expected) begin
                errors = errors + 1;
                $display("Mismatch at vector %0d", i);
            end
        end
        if (errors == 0) $display("PASS Ex3");
        else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
