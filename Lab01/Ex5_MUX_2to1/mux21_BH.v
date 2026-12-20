module mux21_BH(input [1:0] d, input [0:0] sel, output reg y);
    always @(*) begin
        if (sel == 0) y = d[0];
        else y = d[1];
    end
endmodule
