// Experiment 2: 4-bit ALU, adapted to 10 switches.
// A=SW[3:0], B=SW[7:4], op={~KEY[2],SW[9:8]}.
// Hold KEY2 to select op=4..7; release KEY2 for op=0..3.
// HEX5=A; HEX4=B; HEX2=op; HEX0=Y; LEDR[3:0]={N,V,C,Z}.
module lab2_ex2 (
    input CLOCK_50,
    input [3:0] KEY,
    input [9:0] SW,
    output [9:0] LEDR,
    output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5
);
    wire [2:0] op = {~KEY[2], SW[9:8]};
    wire [3:0] y;
    wire c, v, z, n;

    alu4 u_alu (
        .a(SW[3:0]), .b(SW[7:4]), .op(op),
        .y(y), .c(c), .v(v), .z(z), .n(n)
    );

    hex7seg h0 (.hex(y),           .seg(HEX0));
    hex7seg h2 (.hex({1'b0, op}), .seg(HEX2));
    hex7seg h4 (.hex(SW[7:4]),    .seg(HEX4));
    hex7seg h5 (.hex(SW[3:0]),    .seg(HEX5));

    assign HEX1 = 7'b1111111;
    assign HEX3 = 7'b1111111;
    assign LEDR = {6'b000000, n, v, c, z};
endmodule
