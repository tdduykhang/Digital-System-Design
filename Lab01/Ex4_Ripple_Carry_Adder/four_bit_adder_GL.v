module four_bit_adder_GL(input [3:0] a, b, input cin, output [3:0] s, output cout);
    wire [2:0] c;
    full_adder_GL F0 (a[0], b[0], cin, s[0], c[0]);
    full_adder_GL F1 (a[1], b[1], c[0], s[1], c[1]);
    full_adder_GL F2 (a[2], b[2], c[1], s[2], c[2]);
    full_adder_GL F3 (a[3], b[3], c[2], s[3], cout);
endmodule
