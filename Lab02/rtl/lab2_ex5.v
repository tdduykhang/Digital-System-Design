// Experiment 5: Knight Rider on 10 red LEDs + 8-bit LFSR.
// SW[1:0] speeds: 00=2 Hz, 01=5 Hz, 10=10 Hz, 11=20 Hz.
// SW[9:2] = 8-bit seed; KEY1=load seed; KEY3=reset.
// KEY0 HELD DOWN = run LFSR at 5 Hz (replaces SW2 in original board).
// LEDR[9:0]=Knight Rider; HEX5:HEX4=seed; HEX1:HEX0=LFSR.
module lab2_ex5 #(parameter integer CLK_HZ = 50_000_000)
(
    input CLOCK_50,
    input [3:0] KEY,
    input [9:0] SW,
    output [9:0] LEDR,
    output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5
);
    wire rst_n = KEY[3];
    wire t2, t5, t10, t20, tick;
    wire [7:0] rnd;

    tick_gen #(.N(CLK_HZ / 2))  g2  (.clk(CLOCK_50), .rst_n(rst_n), .tick(t2));
    tick_gen #(.N(CLK_HZ / 5))  g5  (.clk(CLOCK_50), .rst_n(rst_n), .tick(t5));
    tick_gen #(.N(CLK_HZ / 10)) g10 (.clk(CLOCK_50), .rst_n(rst_n), .tick(t10));
    tick_gen #(.N(CLK_HZ / 20)) g20 (.clk(CLOCK_50), .rst_n(rst_n), .tick(t20));

    assign tick = (SW[1:0] == 2'd0) ? t2 :
                  (SW[1:0] == 2'd1) ? t5 :
                  (SW[1:0] == 2'd2) ? t10 : t20;

    knight_rider #(.N(10)) u_kr (
        .clk(CLOCK_50), .rst_n(rst_n), .en(tick), .q(LEDR)
    );
    lfsr8 u_random (
        .clk(CLOCK_50), .rst_n(rst_n), .en(t5 && !KEY[0]),
        .load(!KEY[1]), .seed(SW[9:2]), .q(rnd)
    );

    hex7seg h0 (.hex(rnd[3:0]), .seg(HEX0));
    hex7seg h1 (.hex(rnd[7:4]), .seg(HEX1));
    hex7seg h4 (.hex(SW[5:2]), .seg(HEX4));
    hex7seg h5 (.hex(SW[9:6]), .seg(HEX5));
    assign HEX2 = 7'b1111111;
    assign HEX3 = 7'b1111111;
endmodule
