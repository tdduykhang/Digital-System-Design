module half_adder_DF(input a, b, output s, cout);
    assign s = a ^ b;
    assign cout = a & b;
endmodule
