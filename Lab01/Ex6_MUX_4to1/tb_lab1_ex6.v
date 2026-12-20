`timescale 1ns/1ps
module tb_lab1_ex6;
    reg [3:0] d;
    reg [1:0] sel;
    wire df,bh,gl,alt;
    reg expected;
    mux41_DF U0(d,sel,df);
    mux41_BH U1(d,sel,bh);
    mux41_GL U2(d,sel,gl);
    mux41_IF U3(d,sel,alt);
    integer i;
    integer errors = 0;
    initial begin
        for (i = 0; i < 64; i = i + 1) begin
            {d,sel} = i;
            #10;
            expected = d[sel];
            if (df !== expected || bh !== expected || gl !== expected || alt !== expected) begin
                errors = errors + 1;
                $display("Mismatch at vector %0d", i);
            end
        end
        if (errors == 0) $display("PASS Ex6");
        else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
