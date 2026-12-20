module mux161_GL(input [15:0] d, input [3:0] sel, output y);
    wire [3:0] t;
    mux41_GL M0(d[3:0], sel[1:0], t[0]);
    mux41_GL M1(d[7:4], sel[1:0], t[1]);
    mux41_GL M2(d[11:8], sel[1:0], t[2]);
    mux41_GL M3(d[15:12], sel[1:0], t[3]);
    mux41_GL M4(t, sel[3:2], y);
endmodule
