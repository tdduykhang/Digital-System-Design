`timescale 1ns/1ps
module tb_lab2_core;
    reg [3:0] hex = 0, a = 0, b = 0;
    reg [2:0] op = 0;
    wire [6:0] seg;
    wire [3:0] y;
    wire c,v,z,n;
    reg [6:0] patterns [0:15];
    integer i,j,errors=0;
    reg [4:0] t;
    reg [3:0] exp_y;
    reg exp_c,exp_v;

    hex7seg d0(.hex(hex), .seg(seg));
    alu4 d1(.a(a), .b(b), .op(op), .y(y), .c(c), .v(v), .z(z), .n(n));

    initial begin
        patterns[0]=7'b1000000; patterns[1]=7'b1111001;
        patterns[2]=7'b0100100; patterns[3]=7'b0110000;
        patterns[4]=7'b0011001; patterns[5]=7'b0010010;
        patterns[6]=7'b0000010; patterns[7]=7'b1111000;
        patterns[8]=7'b0000000; patterns[9]=7'b0010000;
        patterns[10]=7'b0001000; patterns[11]=7'b0000011;
        patterns[12]=7'b1000110; patterns[13]=7'b0100001;
        patterns[14]=7'b0000110; patterns[15]=7'b0001110;
        for (i=0;i<16;i=i+1) begin
            hex=i; #1;
            if (seg !== patterns[i]) errors=errors+1;
        end
        for (j=0;j<2048;j=j+1) begin
            {op,b,a}=j; #1;
            exp_c=0;exp_v=0;exp_y=0;t=0;
            case(op)
                0: begin t={1'b0,a}+{1'b0,b};exp_y=t[3:0];exp_c=t[4];
                         exp_v=(~(a[3]^b[3]))&(exp_y[3]^a[3]);end
                1: begin t={1'b0,a}+{1'b0,(~b)}+5'd1;exp_y=t[3:0];exp_c=t[4];
                         exp_v=(a[3]^b[3])&(exp_y[3]^a[3]);end
                2: exp_y=a&b;
                3: exp_y=a|b;
                4: exp_y=a^b;
                5: exp_y=~a;
                6: begin exp_y=a<<1;exp_c=a[3];end
                7: begin exp_y=a>>1;exp_c=a[0];end
            endcase
            if(y!==exp_y || c!==exp_c || v!==exp_v || n!==exp_y[3] || z!==(exp_y==0))
                errors=errors+1;
        end
        if(errors==0) $display("PASS: 16 decoder and 2048 ALU vectors");
        else          $display("FAIL: %0d errors",errors);
        $finish;
    end
endmodule
