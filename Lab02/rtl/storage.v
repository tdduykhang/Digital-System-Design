// Experiment 3 storage elements. The latch is intentional.
module d_latch (input g, d, output reg q);
    always @(*) begin
        if (g) q = d;  // no else: hold previous value (intentional latch)
    end
endmodule

module dff_async (input clk, rst_n, d, output reg q);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) q <= 1'b0;
        else        q <= d;
    end
endmodule

module dff_sync (input clk, rst_n, d, output reg q);
    always @(posedge clk) begin
        if (!rst_n) q <= 1'b0;
        else        q <= d;
    end
endmodule

module reg_en #(parameter N = 8)
(
    input clk, rst_n, en,
    input [N-1:0] d,
    output reg [N-1:0] q
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)  q <= {N{1'b0}};
        else if (en) q <= d;
    end
endmodule
