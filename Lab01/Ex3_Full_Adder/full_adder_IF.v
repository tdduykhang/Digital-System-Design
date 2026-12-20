module full_adder_IF(input a, b, cin, output reg s, cout);
    always @(*) begin
        if (a && b && cin) {cout,s} = 2'b11;
        else if ((a && b) || (b && cin) || (a && cin)) {cout,s} = 2'b10;
        else if (a || b || cin) {cout,s} = 2'b01;
        else {cout,s} = 2'b00;
    end
endmodule
