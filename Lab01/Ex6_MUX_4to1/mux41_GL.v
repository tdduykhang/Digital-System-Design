module mux41_GL(input [3:0] d, input [1:0] sel, output y);
    wire n0;
    not N0(n0, sel[0]);
    wire n1;
    not N1(n1, sel[1]);
    wire [3:0] t;
    and G0(t[0], d[0], n0, n1);
    and G1(t[1], d[1], sel[0], n1);
    and G2(t[2], d[2], n0, sel[1]);
    and G3(t[3], d[3], sel[0], sel[1]);
    or Gout(y, t[0], t[1], t[2], t[3]);
endmodule
