module lab1_ex7(input [9:0] SW, output [9:0] LEDR);
    reg [15:0] d;
    wire y;
    always @(*) begin
        d = 16'b0;
        case (SW[9:8])
            2'b00: d[3:0] = SW[7:4];
            2'b01: d[7:4] = SW[7:4];
            2'b10: d[11:8] = SW[7:4];
            2'b11: d[15:12] = SW[7:4];
        endcase
    end
    mux161_GL U1(d, SW[3:0], y);
    assign LEDR = {SW[9:8], 3'b000, SW[3:0], y};
endmodule
