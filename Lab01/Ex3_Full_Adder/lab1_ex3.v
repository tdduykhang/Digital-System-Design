module lab1_ex3(
    input [9:0] SW,
    output reg [9:0] LEDR
);

    wire [1:0] df, bh, gl, alt, iff;

    full_adder_DF U1(SW[0], SW[1], SW[2], df[0], df[1]);
    full_adder_BH U2(SW[0], SW[1], SW[2], bh[0], bh[1]);
    full_adder_GL U3(SW[0], SW[1], SW[2], gl[0], gl[1]);
    full_adder_CASE U4(SW[0], SW[1], SW[2], alt[0], alt[1]);
    full_adder_IF U5(SW[0], SW[1], SW[2], iff[0], iff[1]);

    always @(*) begin
        LEDR = 10'b0;

        case (SW[9:7])
            3'b000: LEDR[1:0] = df;
            3'b001: LEDR[1:0] = bh;
            3'b010: LEDR[1:0] = gl;
            3'b011: LEDR[1:0] = alt;
            3'b100: LEDR[1:0] = iff;
            default: LEDR = 10'b0;
        endcase
    end

endmodule