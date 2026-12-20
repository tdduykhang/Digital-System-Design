// Experiment 3: latch, async DFF, sync DFF, 8-bit enabled register.
// SW0=d, SW1=latch gate, SW[9:2]=register data.
// KEY0=manual clock (press edge), KEY1=reset, KEY2=register enable.
// LEDR0=latch; LEDR1=async DFF; LEDR2=sync DFF.
// LEDR[9:3]=register q[6:0], while HEX1:HEX0 show full 8-bit q.
// NOTE: Manual button clock is an exception for demonstration only.
module lab2_ex3 (
    input CLOCK_50,
    input [3:0] KEY,
    input [9:0] SW,
    output [9:0] LEDR,
    output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5
);
    wire manual_clk = ~KEY[0];
    wire rst_n = KEY[1];
    wire enable = ~KEY[2];
    wire q_latch, q_async, q_sync;
    wire [7:0] q_reg;

    d_latch   u_latch (.g(SW[1]), .d(SW[0]), .q(q_latch));
    dff_async u_async (.clk(manual_clk), .rst_n(rst_n), .d(SW[0]), .q(q_async));
    dff_sync  u_sync  (.clk(manual_clk), .rst_n(rst_n), .d(SW[0]), .q(q_sync));
    reg_en #(.N(8)) u_reg (
        .clk(manual_clk), .rst_n(rst_n), .en(enable),
        .d(SW[9:2]), .q(q_reg)
    );

    assign LEDR = {q_reg[6:0], q_sync, q_async, q_latch};
    hex7seg h0 (.hex(q_reg[3:0]), .seg(HEX0));
    hex7seg h1 (.hex(q_reg[7:4]), .seg(HEX1));
    assign HEX2 = 7'b1111111;
    assign HEX3 = 7'b1111111;
    assign HEX4 = 7'b1111111;
    assign HEX5 = 7'b1111111;
endmodule
