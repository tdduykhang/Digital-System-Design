module allgate_BH(input a, b, output reg yand, yor, ynot, ynand, ynor, yxor, yxnor);
    always @(*) begin
        yand = a & b;
        yor = a | b;
        ynot = ~a;
        ynand = ~(a & b);
        ynor = ~(a | b);
        yxor = a ^ b;
        yxnor = ~(a ^ b);
    end
endmodule
