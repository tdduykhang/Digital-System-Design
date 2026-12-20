module lab1_ex6(input [9:0] SW, output reg [9:0] LEDR);
    wire [0:0] df;
    wire [0:0] bh;
    wire [0:0] gl;
    wire [0:0] alt;
    mux41_DF U1(SW[3:0], SW[5:4], df[0]);
    mux41_BH U2(SW[3:0], SW[5:4], bh[0]);
    mux41_GL U3(SW[3:0], SW[5:4], gl[0]);
    mux41_IF U4(SW[3:0], SW[5:4], alt[0]);

    always @(*) begin
        LEDR = 10'b0;
        case (SW[9:8])
            2'b00: LEDR[0:0] = df;
            2'b01: LEDR[0:0] = bh;
            2'b10: LEDR[0:0] = gl;
            2'b11: LEDR[0:0] = alt;
            default: LEDR = 10'b0;
        endcase
        LEDR[9:8] = SW[9:8];
    end
endmodule
