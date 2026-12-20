module lab1_ex2(input [9:0] SW, output reg [9:0] LEDR);
    wire [1:0] df;
    wire [1:0] bh;
    wire [1:0] gl;
    half_adder_DF U1(SW[0], SW[1], df[0], df[1]);
    half_adder_BH U2(SW[0], SW[1], bh[0], bh[1]);
    half_adder_GL U3(SW[0], SW[1], gl[0], gl[1]);

    always @(*) begin
        LEDR = 10'b0;
        case (SW[9:8])
            2'b00: LEDR[1:0] = df;
            2'b01: LEDR[1:0] = bh;
            2'b10: LEDR[1:0] = gl;
            default: LEDR = 10'b0;
        endcase
        LEDR[9:8] = SW[9:8];
    end
endmodule
