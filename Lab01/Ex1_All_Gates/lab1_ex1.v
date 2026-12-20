module lab1_ex1(input [9:0] SW, output reg [9:0] LEDR);
    wire [6:0] df;
    wire [6:0] bh;
    wire [6:0] gl;
    allgate_DF U1(SW[0], SW[1], df[0], df[1], df[2], df[3], df[4], df[5], df[6]);
    allgate_BH U2(SW[0], SW[1], bh[0], bh[1], bh[2], bh[3], bh[4], bh[5], bh[6]);
    allgate_GL U3(SW[0], SW[1], gl[0], gl[1], gl[2], gl[3], gl[4], gl[5], gl[6]);

    always @(*) begin
        LEDR = 10'b0;
        case (SW[9:8])
            2'b00: LEDR[6:0] = df;
            2'b01: LEDR[6:0] = bh;
            2'b10: LEDR[6:0] = gl;
            default: LEDR = 10'b0;
        endcase
        LEDR[9:8] = SW[9:8];
    end
endmodule
