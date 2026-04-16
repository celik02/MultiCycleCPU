// Copyright (C) 2020  Intel Corporation. All rights reserved.
// Your use of Intel Corporation's design tools, logic functions
// and other software and tools, and any partner logic
// functions, and any output files from any of the foregoing
// (including device programming or simulation files), and any
// associated documentation or information are expressly subject
// to the terms and conditions of the Intel Program License
// Subscription Agreement, the Intel Quartus Prime License Agreement,
// the Intel FPGA IP License Agreement, or other applicable license
// agreement, including, without limitation, that your use is for
// the sole purpose of programming logic devices manufactured by
// Intel and sold by Intel or its authorized distributors.  Please
// refer to the applicable agreement for further details, at
// https://fpgasoftware.intel.com/eula.

// PROGRAM		"Quartus Prime"
// VERSION		"Version 20.1.1 Build 720 11/11/2020 SJ Lite Edition"
// CREATED		"Sun May 08 21:12:34 2022"

module DataPath_verilog(
	CLK,
	RegSrc,
	MemToReg,
	WE3_reg,
	WE_dataMem,
	ALUSrcB,
	ALUSrcA,
	ALUControl,
	ZFlag,
	Aluresult,
	DataOut,
	instruction_out,
	pc4_,
	PC_,
	RD1
);


input wire	CLK;
input wire	RegSrc;
input wire	MemToReg;
input wire	WE3_reg;
input wire	WE_dataMem;
input wire	ALUSrcB;
input wire	ALUSrcA;
input wire	[2:0] ALUControl;
output wire	ZFlag;
output wire	[31:0] Aluresult;
output wire	[31:0] DataOut;
output wire	[31:0] instruction_out;
output wire	[31:0] pc4_;
output wire	[31:0] PC_;
output wire	[31:0] RD1;

wire	[31:0] extended_imm;
wire	[31:0] instruction;
wire	[31:0] pc4;
wire	[31:0] r15;
wire	[31:0] rd2;
wire	[31:0] result;
wire	[31:0] SYNTHESIZED_WIRE_0;
wire	[31:0] SYNTHESIZED_WIRE_1;
wire	[3:0] SYNTHESIZED_WIRE_2;
wire	[31:0] SYNTHESIZED_WIRE_15;
wire	[31:0] SYNTHESIZED_WIRE_4;
wire	[31:0] SYNTHESIZED_WIRE_5;
wire	[0:31] SYNTHESIZED_WIRE_6;
wire	SYNTHESIZED_WIRE_7;
wire	SYNTHESIZED_WIRE_8;
wire	SYNTHESIZED_WIRE_9;
wire	[31:0] SYNTHESIZED_WIRE_16;
wire	[31:0] SYNTHESIZED_WIRE_13;
wire	SYNTHESIZED_WIRE_14;

assign	Aluresult = SYNTHESIZED_WIRE_16;
assign	DataOut = SYNTHESIZED_WIRE_13;
assign	PC_ = SYNTHESIZED_WIRE_15;
assign	RD1 = SYNTHESIZED_WIRE_5;
assign	SYNTHESIZED_WIRE_6 = 0;
assign	SYNTHESIZED_WIRE_7 = 0;
assign	SYNTHESIZED_WIRE_8 = 1;
assign	SYNTHESIZED_WIRE_14 = 0;




ALU	b2v_ALU1(
	.A(SYNTHESIZED_WIRE_0),
	.B(SYNTHESIZED_WIRE_1),
	.I(ALUControl),


	.Z(SYNTHESIZED_WIRE_9),

	.F(SYNTHESIZED_WIRE_16));
	defparam	b2v_ALU1.W = 32;


extender	b2v_EXTEND(
	.in(instruction[11:0]),
	.out(extended_imm));
	defparam	b2v_EXTEND.W = 32;



regFile16	b2v_inst11(
	.WE3(WE3_reg),
	.CLK(CLK),
	.A1(instruction[19:16]),
	.A2(SYNTHESIZED_WIRE_2),
	.A3(instruction[15:12]),
	.R15(r15),
	.WD3(result),
	.RD1(SYNTHESIZED_WIRE_5),
	.RD2(rd2));
	defparam	b2v_inst11.W = 32;


add4	b2v_inst123(
	.in1(SYNTHESIZED_WIRE_15),
	.out(pc4));
	defparam	b2v_inst123.W = 32;


mux_2x1	b2v_inst13(
	.sel(RegSrc),
	.in0(instruction[3:0]),
	.in1(instruction[15:12]),
	.out(SYNTHESIZED_WIRE_2));
	defparam	b2v_inst13.N = 4;


mux_2x1	b2v_inst14(
	.sel(ALUSrcB),
	.in0(SYNTHESIZED_WIRE_4),
	.in1(extended_imm),
	.out(SYNTHESIZED_WIRE_1));
	defparam	b2v_inst14.N = 32;


mux_2x1	b2v_inst15(
	.sel(ALUSrcA),
	.in0(SYNTHESIZED_WIRE_5),
	.in1(SYNTHESIZED_WIRE_6),
	.out(SYNTHESIZED_WIRE_0));
	defparam	b2v_inst15.N = 32;


reg_w_rst_en	b2v_inst17_ZFLAG(
	.clk(CLK),
	.rst(SYNTHESIZED_WIRE_7),
	.en(SYNTHESIZED_WIRE_8),
	.in(SYNTHESIZED_WIRE_9),
	.out(ZFlag));
	defparam	b2v_inst17_ZFLAG.N = 1;





add4	b2v_inst223(
	.in1(pc4),
	.out(r15));
	defparam	b2v_inst223.W = 32;


instruction_memory	b2v_inst6(
	.address(SYNTHESIZED_WIRE_15),
	.data_out(instruction));
	defparam	b2v_inst6.W = 32;


data_memory	b2v_inst9(
	.WE(WE_dataMem),
	.CLK(CLK),
	.A(SYNTHESIZED_WIRE_16),
	.WD(rd2),
	.RD(SYNTHESIZED_WIRE_13));


mux_2x1	b2v_inst_mux12(
	.sel(MemToReg),
	.in0(SYNTHESIZED_WIRE_16),
	.in1(SYNTHESIZED_WIRE_13),
	.out(result));
	defparam	b2v_inst_mux12.N = 32;


reg_w_sync_reset	b2v_PC(
	.clk(CLK),
	.rst(SYNTHESIZED_WIRE_14),
	.in(pc4),
	.out(SYNTHESIZED_WIRE_15));
	defparam	b2v_PC.N = 32;


shifter	b2v_shifter1(
	.in(rd2),
	.SH(instruction[6:5]),
	.sham5(instruction[11:7]),
	.out(SYNTHESIZED_WIRE_4));

assign	instruction_out = instruction;
assign	pc4_ = pc4;

endmodule
