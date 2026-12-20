// One-clock-wide clock-enable tick, exactly once per N input cycles.
module tick_gen #(parameter integer N = 50_000_000)
(
    input clk, rst_n,
    output reg tick
);
    localparam integer W = (N > 1) ? $clog2(N) : 1;
    reg [W-1:0] cnt;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt  <= {W{1'b0}};
            tick <= 1'b0;
        end else if (cnt == N - 1) begin
            cnt  <= {W{1'b0}};
            tick <= 1'b1;
        end else begin
            cnt  <= cnt + 1'b1;
            tick <= 1'b0;
        end
    end
endmodule

// Cascaded BCD: co must include en and !clr to pulse only on wrap.
module bcd_counter #(parameter [3:0] MAX = 4'd9)
(
    input clk, rst_n, clr, en,
    output reg [3:0] q,
    output co
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)       q <= 4'd0;
        else if (clr)     q <= 4'd0;
        else if (en) begin
            if (q == MAX) q <= 4'd0;
            else          q <= q + 4'd1;
        end
    end

    assign co = en && (q == MAX) && !clr;
endmodule
