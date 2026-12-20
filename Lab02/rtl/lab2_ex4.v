// Experiment 4: MM:SS stopwatch (Verilog counters).
// SW0=run, SW9=100x fast; KEY0=clear, KEY3=async reset.
// HEX3..HEX0=MM:SS. HEX5..HEX4=two selected student-ID digits.
// KEY2 pressed: show upper two student-ID digits, otherwise lower two.
module lab2_ex4 #(
    parameter integer CLK_HZ = 50_000_000,
    parameter [15:0] STUDENT_ID = 16'h3010
)(
    input CLOCK_50,
    input [3:0] KEY,
    input [9:0] SW,
    output [9:0] LEDR,
    output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5
);
    wire rst_n = KEY[3];
    wire clr = ~KEY[0];
    wire run = SW[0];
    wire tick_1hz, tick_100hz, tick;
    wire [3:0] s0, s1, m0, m1;
    wire c0, c1, c2;
    reg blink;
    wire [7:0] id_half = KEY[2] ? STUDENT_ID[7:0] : STUDENT_ID[15:8];

    tick_gen #(.N(CLK_HZ))       t1 (.clk(CLOCK_50), .rst_n(rst_n), .tick(tick_1hz));
    tick_gen #(.N(CLK_HZ / 100)) t2 (.clk(CLOCK_50), .rst_n(rst_n), .tick(tick_100hz));
    assign tick = SW[9] ? tick_100hz : tick_1hz;

    bcd_counter #(.MAX(4'd9)) ones_s (
        .clk(CLOCK_50), .rst_n(rst_n), .clr(clr), .en(tick && run), .q(s0), .co(c0)
    );
    bcd_counter #(.MAX(4'd5)) tens_s (
        .clk(CLOCK_50), .rst_n(rst_n), .clr(clr), .en(c0), .q(s1), .co(c1)
    );
    bcd_counter #(.MAX(4'd9)) ones_m (
        .clk(CLOCK_50), .rst_n(rst_n), .clr(clr), .en(c1), .q(m0), .co(c2)
    );
    bcd_counter #(.MAX(4'd5)) tens_m (
        .clk(CLOCK_50), .rst_n(rst_n), .clr(clr), .en(c2), .q(m1), .co()
    );

    always @(posedge CLOCK_50 or negedge rst_n) begin
        if (!rst_n)        blink <= 1'b0;
        else if (clr)      blink <= 1'b0;
        else if (tick && run) blink <= ~blink;
    end

    hex7seg h0 (.hex(s0),            .seg(HEX0));
    hex7seg h1 (.hex(s1),            .seg(HEX1));
    hex7seg h2 (.hex(m0),            .seg(HEX2));
    hex7seg h3 (.hex(m1),            .seg(HEX3));
    hex7seg h4 (.hex(id_half[3:0]),  .seg(HEX4));
    hex7seg h5 (.hex(id_half[7:4]),  .seg(HEX5));

    assign LEDR = {8'b0, SW[0], blink};
endmodule
