module full_adder_CASE(input a, b, cin, output reg s, cout);
    always @(*) begin
        case ({a,b,cin})
            3'b000: {cout,s} = 2'b00;
            3'b001: {cout,s} = 2'b01;
            3'b010: {cout,s} = 2'b01;
            3'b011: {cout,s} = 2'b10;
            3'b100: {cout,s} = 2'b01;
            3'b101: {cout,s} = 2'b10;
            3'b110: {cout,s} = 2'b10;
            3'b111: {cout,s} = 2'b11;
            default: {cout,s} = 2'b00;
        endcase
    end
endmodule
