module four_bit_adder_DF(input [3:0] a, b, input cin, output [3:0] s, output cout);
    assign {cout,s} = {1'b0,a} + {1'b0,b} + cin;
endmodule
