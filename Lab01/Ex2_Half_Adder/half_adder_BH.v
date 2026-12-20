module half_adder_BH(input a, b, output reg s, cout);
    always @(*) begin
        s = a ^ b;
        cout = a & b;
    end
endmodule
