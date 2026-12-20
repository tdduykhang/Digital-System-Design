module full_adder_GL(input a, b, cin, output s, cout);
    wire x, y, z;
    xor G1(x, a, b);
    xor G2(s, x, cin);
    and G3(y, x, cin);
    and G4(z, a, b);
    or G5(cout, y, z);
endmodule
