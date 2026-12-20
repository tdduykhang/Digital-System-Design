module mux41_IF(input [3:0] d, input [1:0] sel, output reg y);
    always @(*) begin
        if (sel == 0) y = d[0];
        else if (sel == 1) y = d[1];
        else if (sel == 2) y = d[2];
        else y = d[3];
    end
endmodule
