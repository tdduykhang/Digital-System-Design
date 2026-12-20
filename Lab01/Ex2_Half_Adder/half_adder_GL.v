module half_adder_GL(input a, b, output s, cout);
    xor G1(s, a, b);
    and G2(cout, a, b);
endmodule
