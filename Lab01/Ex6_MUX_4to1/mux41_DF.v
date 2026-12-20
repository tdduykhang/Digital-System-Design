module mux41_DF(input [3:0] d, input [1:0] sel, output y);
    assign y = (d[0] & ~sel[0] & ~sel[1]) | (d[1] & sel[0] & ~sel[1]) | (d[2] & ~sel[0] & sel[1]) | (d[3] & sel[0] & sel[1]);
endmodule
