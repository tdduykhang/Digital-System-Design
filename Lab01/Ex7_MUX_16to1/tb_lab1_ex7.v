`timescale 1ns/1ps
module tb_lab1_ex7;
    reg [15:0] d;
    reg [3:0] sel;
    wire y;
    reg expected;
    integer j;
    mux161_GL U1(d,sel,y);
    integer i;
    integer errors = 0;
    initial begin
        for (j = 0; j < 16; j = j + 1) begin
            d = 16'b1 << j;
            for (i = 0; i < 16; i = i + 1) begin
                sel = i;
                #10;
                expected = d[sel];
                if (y !== expected) errors = errors + 1;
            end
        end
        d = 16'hFFFF;
        for (i = 0; i < 16; i = i + 1) begin
            sel = i; #10;
            if (y !== 1'b1) errors = errors + 1;
        end
        d = 16'h0000;
        for (i = 0; i < 16; i = i + 1) begin
            sel = i; #10;
            if (y !== 1'b0) errors = errors + 1;
        end
        if (errors == 0) $display("PASS Ex7");
        else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
