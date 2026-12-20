module lab1_ex5(input [9:0] SW, output reg [9:0] LEDR);
    wire [0:0] df;
    wire [0:0] bh;
    wire [0:0] gl;
    mux21_DF U1(SW[1:0], SW[2:2], df[0]);
    mux21_BH U2(SW[1:0], SW[2:2], bh[0]);
    mux21_GL U3(SW[1:0], SW[2:2], gl[0]);

    always @(*) begin
        LEDR = 10'b0;
        case (SW[9:8])
            2'b00: LEDR[0:0] = df;
            2'b01: LEDR[0:0] = bh;
            2'b10: LEDR[0:0] = gl;
            default: LEDR = 10'b0;
        endcase
        LEDR[9:8] = SW[9:8];
    end
endmodule
