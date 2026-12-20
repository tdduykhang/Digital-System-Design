`timescale 1ns/1ps
module tb_lab1_ex5;
    reg [1:0] d;
    reg [0:0] sel;
    wire df,bh,gl;
    reg expected;
    mux21_DF U0(d,sel,df);
    mux21_BH U1(d,sel,bh);
    mux21_GL U2(d,sel,gl);
    integer i;
    integer errors = 0;
    initial begin
        for (i = 0; i < 8; i = i + 1) begin
            {d,sel} = i;
            #10;
            expected = d[sel];
            if (df !== expected || bh !== expected || gl !== expected) begin
                errors = errors + 1;
                $display("Mismatch at vector %0d", i);
            end
        end
        if (errors == 0) $display("PASS Ex5");
        else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
