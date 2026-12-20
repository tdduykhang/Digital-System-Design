module lab1_ex4(input [9:0] SW, input [1:0] KEY, output reg [9:0] LEDR);
    wire [4:0] df;
    wire [4:0] bh;
    wire [4:0] gl;
    four_bit_adder_DF U1(SW[3:0], SW[7:4], SW[8], df[3:0], df[4]);
    four_bit_adder_BH U2(SW[3:0], SW[7:4], SW[8], bh[3:0], bh[4]);
    four_bit_adder_GL U3(SW[3:0], SW[7:4], SW[8], gl[3:0], gl[4]);

    always @(*) begin
        LEDR = 10'b0;
        case (~KEY[1:0])
            2'b00: LEDR[4:0] = df;
            2'b01: LEDR[4:0] = bh;
            2'b10: LEDR[4:0] = gl;
            default: LEDR = 10'b0;
        endcase
        LEDR[9:8] = ~KEY[1:0];
    end
endmodule
