`timescale 1ns/1ps

module datapath (
    input clk, reset, en,
    input memtoreg, pcsrc,
    input alusrc, regdst,
    input regwrite, jump,
    input [2:0] alucontrol,
    output zero,
    output [31:0] pc,
    input [31:0] instr,
    output [31:0] aluout, writedata,
    input [31:0] readdata,
    input [4:0] dbg_ra,
    output [31:0] dbg_rd
);

    wire [4:0] writereg;
    wire [31:0] pcnext, pcnextbr, pcplus4, pcbranch;
    wire [31:0] signimm, signimmsh;
    wire [31:0] srca, srcb;
    wire [31:0] result;

    flopenr #(32) pcreg (
        .clk(clk),
        .reset(reset),
        .en(en),
        .d(pcnext),
        .q(pc)
    );

    adder pcadd1 (
        .a(pc),
        .b(32'd4),
        .y(pcplus4)
    );

    regfile rf (
        .clk(clk),
        .we3(regwrite & en),
        .ra1(instr[25:21]),
        .ra2(instr[20:16]),
        .wa3(writereg),
        .wd3(result),
        .rd1(srca),
        .rd2(writedata),
        .ra3(dbg_ra),
        .rd3(dbg_rd)
    );

    mux2 #(5) wrmux (
        .d0(instr[20:16]),
        .d1(instr[15:11]),
        .s(regdst),
        .y(writereg)
    );

    signext se (
        .a(instr[15:0]),
        .y(signimm)
    );

    mux2 #(32) srcbmux (
        .d0(writedata),
        .d1(signimm),
        .s(alusrc),
        .y(srcb)
    );

    alu alu (
        .a(srca),
        .b(srcb),
        .alucontrol(alucontrol),
        .result(aluout),
        .zero(zero)
    );

    mux2 #(32) resmux (
        .d0(aluout),
        .d1(readdata),
        .s(memtoreg),
        .y(result)
    );

    sl2 immsh (
        .a(signimm),
        .y(signimmsh)
    );

    adder pcadd2 (
        .a(pcplus4),
        .b(signimmsh),
        .y(pcbranch)
    );

    mux2 #(32) pcbrmux (
        .d0(pcplus4),
        .d1(pcbranch),
        .s(pcsrc),
        .y(pcnextbr)
    );

    mux2 #(32) pcmux (
        .d0(pcnextbr),
        .d1({pcplus4[31:28], instr[25:0], 2'b00}),
        .s(jump),
        .y(pcnext)
    );

endmodule