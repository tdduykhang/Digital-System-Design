// 4-bit ALU from teacher's Experiment 2: N,V,C,Z flags.
module alu4 (
    input [3:0] a, b,
    input [2:0] op,
    output reg [3:0] y,
    output reg c, v,
    output z, n
);
    reg [4:0] t;

    always @(*) begin
        t = 5'b00000;
        y = 4'b0000;
        c = 1'b0;
        v = 1'b0;

        case (op)
            3'b000: begin                      // ADD
                t = {1'b0, a} + {1'b0, b};
                y = t[3:0];
                c = t[4];
                v = (~(a[3] ^ b[3])) & (y[3] ^ a[3]);
            end
            3'b001: begin                      // SUB: C=1 means no borrow
                t = {1'b0, a} + {1'b0, (~b)} + 5'd1;
                y = t[3:0];
                c = t[4];
                v = (a[3] ^ b[3]) & (y[3] ^ a[3]);
            end
            3'b010: y = a & b;
            3'b011: y = a | b;
            3'b100: y = a ^ b;
            3'b101: y = ~a;
            3'b110: begin y = a << 1; c = a[3]; end
            3'b111: begin y = a >> 1; c = a[0]; end
            default: y = 4'b0000;
        endcase
    end

    assign z = (y == 4'b0000);
    assign n = y[3];
endmodule
