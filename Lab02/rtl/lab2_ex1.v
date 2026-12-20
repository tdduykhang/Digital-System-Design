// Experiment 1: 7-segment decoder on DE10-Standard (6 HEX, 10 SW).
// SW[7:4] -> HEX1; SW[3:0] -> HEX0; HEX5..HEX2 -> student ID.
// KEY0 pressed blanks HEX1..HEX0. SW[9:8] unused; LEDR mirrors SW.
module lab2_ex1 #(parameter [15:0] STUDENT_ID = 16'h3010)
(
    input CLOCK_50,
    input [3:0] KEY,
    input [9:0] SW,
    output [9:0] LEDR,
    output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5
);
    wire [6:0] digits0, digits1;

    hex7seg h0 (.hex(SW[3:0]), .seg(digits0));
    hex7seg h1 (.hex(SW[7:4]), .seg(digits1));
    hex7seg h2 (.hex(STUDENT_ID[3:0]),   .seg(HEX2));
    hex7seg h3 (.hex(STUDENT_ID[7:4]),   .seg(HEX3));
    hex7seg h4 (.hex(STUDENT_ID[11:8]),  .seg(HEX4));
    hex7seg h5 (.hex(STUDENT_ID[15:12]), .seg(HEX5));

    assign HEX0 = !KEY[0] ? 7'b1111111 : digits0;
    assign HEX1 = !KEY[0] ? 7'b1111111 : digits1;
    assign LEDR = SW;
endmodule
