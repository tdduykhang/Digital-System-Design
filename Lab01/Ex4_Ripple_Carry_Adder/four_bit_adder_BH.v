module four_bit_adder_BH(input [3:0] a, b, input cin, output reg [3:0] s, output reg cout);
    always @(*) begin
        {cout,s} = {1'b0,a} + {1'b0,b} + cin;
    end
endmodule
