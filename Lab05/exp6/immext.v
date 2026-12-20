`timescale 1ns/1ps

module immext (
    input [15:0] a,
    input zeroext,
    output [31:0] y
);

    assign y = zeroext ? {16'b0, a} : {{16{a[15]}}, a};

endmodule