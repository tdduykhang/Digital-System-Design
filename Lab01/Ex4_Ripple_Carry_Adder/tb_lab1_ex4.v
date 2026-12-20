`timescale 1ns/1ps
module tb_lab1_ex4;
    reg [3:0] a,b;
    reg cin;
    wire [4:0] df,bh,gl;
    reg [4:0] expected;
    four_bit_adder_DF U0(a,b,cin,df[3:0],df[4]);
    four_bit_adder_BH U1(a,b,cin,bh[3:0],bh[4]);
    four_bit_adder_GL U2(a,b,cin,gl[3:0],gl[4]);
    integer i;
    integer errors = 0;
    initial begin
        for (i = 0; i < 512; i = i + 1) begin
            {a,b,cin} = i;
            #10;
            expected = {1'b0,a} + {1'b0,b} + cin;
            if (df !== expected || bh !== expected || gl !== expected) begin
                errors = errors + 1;
                $display("Mismatch at vector %0d", i);
            end
        end
        if (errors == 0) $display("PASS Ex4");
        else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
