`timescale 1ns/1ps
module tb_lab2_sequential;
    reg clk = 0;
    always #10 clk = ~clk;
    reg rst_n = 0;
    reg en = 0, load = 0;
    reg [7:0] seed = 8'h01;
    wire [7:0] rnd;
    wire [9:0] light;
    wire tick;
    wire [3:0] ones, tens;
    wire c0, c1;
    integer i, errors=0;
    reg [7:0] expected;
    integer count;

    tick_gen #(.N(4)) tick4(.clk(clk), .rst_n(rst_n), .tick(tick));
    bcd_counter #(.MAX(4'd9)) b0 (.clk(clk), .rst_n(rst_n), .clr(1'b0), .en(tick), .q(ones), .co(c0));
    bcd_counter #(.MAX(4'd5)) b1 (.clk(clk), .rst_n(rst_n), .clr(1'b0), .en(c0),   .q(tens), .co(c1));
    knight_rider #(.N(10)) kr(.clk(clk), .rst_n(rst_n), .en(en), .q(light));
    lfsr8 lf(.clk(clk), .rst_n(rst_n), .en(en), .load(load), .seed(seed), .q(rnd));

    initial begin
        #2; rst_n=1;
        for(i=0;i<4*65;i=i+1) @(negedge clk);
        // 65 ticks: 60 wraps seconds to 00, then reaches 05.
        if (ones !== 4'd5 || tens !== 4'd0) errors=errors+1;
        rst_n=0; #3; rst_n=1;
        en=1;
        expected=8'h01;
        for(i=0;i<255;i=i+1) begin
            @(negedge clk);
            expected={expected[6:0],(expected[7]^expected[5]^expected[4]^expected[3])};
            if (rnd !== expected) errors=errors+1;
            if ((light & (light-1'b1)) !== 0 || light == 0) errors=errors+1;
        end
        if (expected !== 8'h01) errors=errors+1;
        // A zero seed must become 01.
        seed=0;load=1;@(negedge clk);load=0;
        if(rnd !== 8'h01) errors=errors+1;
        $display("Sequential checks: errors=%0d => %s", errors, errors ? "FAIL":"PASS");
        $finish;
    end
endmodule
