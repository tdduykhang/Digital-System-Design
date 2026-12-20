// Bouncing Knight Rider: exactly one LED on at any time.
module knight_rider #(parameter N = 10)
(
    input clk, rst_n, en,
    output reg [N-1:0] q
);
    reg dir;  // 1 = towards higher LED index

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q   <= {{(N-1){1'b0}}, 1'b1};
            dir <= 1'b1;
        end else if (en) begin
            if (dir) begin
                if (q[N-1]) begin
                    q   <= q >> 1;
                    dir <= 1'b0;
                end else begin
                    q   <= q << 1;
                end
            end else begin
                if (q[0]) begin
                    q   <= q << 1;
                    dir <= 1'b1;
                end else begin
                    q   <= q >> 1;
                end
            end
        end
    end
endmodule

// 8-bit maximal-length Fibonacci LFSR: x^8+x^6+x^5+x^4+1.
module lfsr8 (
    input clk, rst_n, en, load,
    input [7:0] seed,
    output reg [7:0] q
);
    wire feedback = q[7] ^ q[5] ^ q[4] ^ q[3];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)      q <= 8'h01;
        else if (load)   q <= (seed == 8'h00) ? 8'h01 : seed;
        else if (en)     q <= {q[6:0], feedback};
    end
endmodule
