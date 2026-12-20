module mux21_GL(input [1:0] d, input [0:0] sel, output y);
    wire n0;
    not N0(n0, sel[0]);
    wire [1:0] t;
    and G0(t[0], d[0], n0);
    and G1(t[1], d[1], sel[0]);
    or Gout(y, t[0], t[1]);
endmodule
