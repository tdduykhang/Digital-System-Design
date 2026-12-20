module full_adder_BH(input a, b, cin, output reg s, cout);
    always @(*) begin
        s = a ^ b ^ cin;
        cout = (a & b) | (b & cin) | (a & cin);
    end
endmodule
