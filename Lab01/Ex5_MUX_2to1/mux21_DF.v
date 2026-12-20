module mux21_DF(input [1:0] d, input [0:0] sel, output y);
    assign y = (d[0] & ~sel[0]) | (d[1] & sel[0]);
endmodule
