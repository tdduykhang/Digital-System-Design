// ============================================================================
//  lab8_top: the single-cycle MIPS processor on the DE2-115
// ============================================================================
`timescale 1ns/1ps

module lab5_de10_top #(
    parameter PROG0 = "memfile.dat",
    parameter PROG1 = "fib.dat",
    parameter N_SLOW = 25_000_000
)(
    input CLOCK_50,
    input [3:0] KEY,
    input [9:0] SW,
    output [9:0] LEDR,
    output [6:0] HEX0, HEX1, HEX2,
    output [6:0] HEX3, HEX4, HEX5
);

    wire clk = CLOCK_50;

    reg [1:0] rsync;

    always @(posedge clk or negedge KEY[1])
        if (!KEY[1])
            rsync <= 2'b11;
        else
            rsync <= {rsync[0], 1'b0};

    wire reset = rsync[1];

    wire step, pressed0, tick_slow;

    key_pulse kp0 (
        .clk(clk),
        .rst_n(~reset),
        .key_n(KEY[0]),
        .pulse(step),
        .pressed(pressed0)
    );

    tick_gen #(.N(N_SLOW)) ts (
        .clk(clk),
        .rst_n(~reset),
        .tick(tick_slow)
    );

    wire en = ~reset & (SW[9] ? tick_slow : step);

    wire [31:0] pc, instr, instr0, instr1;
    wire [31:0] dataadr, writedata, readdata;
    wire [31:0] regval, memval;
    wire memwrite;
    wire [8:0] ctrl;
    wire [2:0] alucontrol;

    reg prog;

    always @(posedge clk)
        if (reset)
            prog <= SW[8];

    mips cpu (
        .clk(clk),
        .reset(reset),
        .en(en),
        .pc(pc),
        .instr(instr),
        .memwrite(memwrite),
        .aluout(dataadr),
        .writedata(writedata),
        .readdata(readdata),
        .dbg_ra(SW[4:0]),
        .dbg_rd(regval),
        .dbg_ctrl(ctrl),
        .dbg_alucontrol(alucontrol)
    );

    imem #(.FILE(PROG0)) im0 (
        .a(pc[7:2]),
        .rd(instr0)
    );

    imem #(.FILE(PROG1)) im1 (
        .a(pc[7:2]),
        .rd(instr1)
    );

    assign instr = prog ? instr1 : instr0;

    dmem dm (
        .clk(clk),
        .we(memwrite & en),
        .a(dataadr),
        .wd(writedata),
        .rd(readdata),
        .a2({1'b0, SW[4:0]}),
        .rd2(memval)
    );

    reg [31:0] count;
    reg pass, blink;

    always @(posedge clk)
        if (reset) begin
            count <= 0;
            pass <= 0;
            blink <= 0;
        end
        else if (en) begin
            count <= count + 1'b1;
            blink <= ~blink;

            if (memwrite &&
                dataadr == 32'd84 &&
                writedata == 32'd7)
                pass <= 1'b1;
        end

    wire halted =
        (instr[31:26] == 6'b000010) &&
        ({pc[31:28], instr[25:0], 2'b00} == pc);

    reg [31:0] show;

    always @(*) begin
        case (SW[7:5])
            3'd0: show = pc;
            3'd1: show = instr;
            3'd2: show = dataadr;
            3'd3: show = writedata;
            3'd4: show = regval;
            3'd5: show = memval;
            3'd6: show = count;
            3'd7: show = readdata;
            default: show = 32'b0;
        endcase
    end

    wire [23:0] display_value =
        KEY[2] ? show[23:0] : {16'b0, show[31:24]};

    hex7seg h0 (.hex(display_value[3:0]), .seg(HEX0));
    hex7seg h1 (.hex(display_value[7:4]), .seg(HEX1));
    hex7seg h2 (.hex(display_value[11:8]), .seg(HEX2));
    hex7seg h3 (.hex(display_value[15:12]), .seg(HEX3));
    hex7seg h4 (.hex(display_value[19:16]), .seg(HEX4));
    hex7seg h5 (.hex(display_value[23:20]), .seg(HEX5));

    assign LEDR[9] = pass;
    assign LEDR[8] = halted;
    assign LEDR[7] = blink;
    assign LEDR[6] = memwrite;
    assign LEDR[5] = ctrl[0];
    assign LEDR[4:2] = alucontrol;
    assign LEDR[1] = ctrl[8];
    assign LEDR[0] = ctrl[7];

endmodule

