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
// CREATED		"Sun Jun 05 18:21:49 2022"

module MultiCycleDatapath_verilog(
	CLK,
	IRWrite,
	PCSource,
	LRWrite,
	PCWrite,
	RegSrc0,
	ALUSrcA,
	ImmSrc,
	MemWrite,
	RegWrite,
	PCReset,
	RegSrc1,
	Add0,
	AdrSrc,
	ALUControl,
	ALUSrcB,
	ResultSrc,
	flags,
	opcode,
	R0_OUT
);


input wire	CLK;
input wire	IRWrite;
input wire	PCSource;
input wire	LRWrite;
input wire	PCWrite;
input wire	RegSrc0;
input wire	ALUSrcA;
input wire	ImmSrc;
input wire	MemWrite;
input wire	RegWrite;
input wire	PCReset;
input wire	RegSrc1;
input wire	Add0;
input wire	[1:0] AdrSrc;
input wire	[2:0] ALUControl;
input wire	[1:0] ALUSrcB;
input wire	[1:0] ResultSrc;
output wire	[1:0] flags;
output wire	[15:0] opcode;
output wire	[7:0] R0_OUT;

wire	[1:0] alu_flags;
wire	[7:0] alu_output;
wire	[7:0] data;
wire	[7:0] ExtImm;
wire	[15:0] IROut;
wire	[7:0] PC;
wire	[15:0] rd;
wire	[7:0] result;
wire	[7:0] WriteData;
wire	[7:0] SYNTHESIZED_WIRE_0;
wire	[7:0] SYNTHESIZED_WIRE_1;
wire	[7:0] SYNTHESIZED_WIRE_2;
wire	SYNTHESIZED_WIRE_3;
wire	SYNTHESIZED_WIRE_4;
wire	[7:0] SYNTHESIZED_WIRE_5;
wire	[7:0] SYNTHESIZED_WIRE_6;
wire	SYNTHESIZED_WIRE_7;
wire	[7:0] SYNTHESIZED_WIRE_8;
wire	[2:0] SYNTHESIZED_WIRE_9;
wire	SYNTHESIZED_WIRE_10;
wire	SYNTHESIZED_WIRE_11;
wire	[7:0] SYNTHESIZED_WIRE_12;
wire	SYNTHESIZED_WIRE_13;
wire	SYNTHESIZED_WIRE_14;
wire	[7:0] SYNTHESIZED_WIRE_15;
wire	[7:0] SYNTHESIZED_WIRE_16;
wire	[0:7] SYNTHESIZED_WIRE_17;
wire	[7:0] SYNTHESIZED_WIRE_18;
wire	SYNTHESIZED_WIRE_19;
wire	SYNTHESIZED_WIRE_20;
wire	[7:0] SYNTHESIZED_WIRE_21;
wire	[2:0] SYNTHESIZED_WIRE_22;
wire	[2:0] SYNTHESIZED_WIRE_23;

assign	SYNTHESIZED_WIRE_3 = 0;
assign	SYNTHESIZED_WIRE_4 = 1;
assign	SYNTHESIZED_WIRE_7 = 0;
assign	SYNTHESIZED_WIRE_10 = 0;
assign	SYNTHESIZED_WIRE_11 = 1;
assign	SYNTHESIZED_WIRE_13 = 0;
assign	SYNTHESIZED_WIRE_14 = 1;
assign	SYNTHESIZED_WIRE_17 = 0;
assign	SYNTHESIZED_WIRE_19 = 0;
assign	SYNTHESIZED_WIRE_20 = 0;




mux_4x1	b2v_address_select(
	.in0(PC),
	.in1(result),
	.in2(SYNTHESIZED_WIRE_0),
	.in3(WriteData),
	.sel(AdrSrc),
	.out(SYNTHESIZED_WIRE_6));
	defparam	b2v_address_select.N = 8;


ALU	b2v_ALU_inst(
	.A(SYNTHESIZED_WIRE_1),
	.B(SYNTHESIZED_WIRE_2),
	.I(ALUControl),
	.C_out(alu_flags[1]),
	
	.Z(alu_flags[0]),
	
	.F(alu_output));
	defparam	b2v_ALU_inst.W = 8;


reg_w_rst_en	b2v_ALUResult_reg(
	.clk(CLK),
	.rst(SYNTHESIZED_WIRE_3),
	.en(SYNTHESIZED_WIRE_4),
	.in(alu_output),
	.out(SYNTHESIZED_WIRE_8));
	defparam	b2v_ALUResult_reg.N = 8;


mux_4x1	b2v_ALUSrcB_mux(
	.in0(WriteData),
	.in1(ExtImm),
	.in2(SYNTHESIZED_WIRE_5),
	
	.sel(ALUSrcB),
	.out(SYNTHESIZED_WIRE_2));
	defparam	b2v_ALUSrcB_mux.N = 8;


const_val_generator	b2v_const_val2(
	.output_data(SYNTHESIZED_WIRE_9));
	defparam	b2v_const_val2.const_val = 7;
	defparam	b2v_const_val2.data_W = 3;


data_memory	b2v_data_memory_inst(
	.WE(MemWrite),
	.CLK(CLK),
	.A(SYNTHESIZED_WIRE_6),
	.WD(WriteData),
	.RD(rd));


reg_w_sync_reset	b2v_DataRegister(
	.clk(CLK),
	.rst(SYNTHESIZED_WIRE_7),
	.in(rd[7:0]),
	.out(data));
	defparam	b2v_DataRegister.N = 8;


extender	b2v_extender_inst(
	.select(ImmSrc),
	.in(IROut[7:0]),
	.out(ExtImm));
	defparam	b2v_extender_inst.W = 8;


mux_4x1	b2v_inst(
	.in0(SYNTHESIZED_WIRE_8),
	.in1(data),
	.in2(alu_output),
	
	.sel(ResultSrc),
	.out(result));
	defparam	b2v_inst.N = 8;


mux_2x1	b2v_inst11(
	.sel(RegSrc0),
	.in0(IROut[10:8]),
	.in1(SYNTHESIZED_WIRE_9),
	.out(SYNTHESIZED_WIRE_22));
	defparam	b2v_inst11.N = 3;


mux_2x1	b2v_inst13(
	.sel(RegSrc1),
	.in0(IROut[2:0]),
	.in1(IROut[7:5]),
	.out(SYNTHESIZED_WIRE_23));
	defparam	b2v_inst13.N = 3;


reg_w_rst_en	b2v_inst14(
	.clk(CLK),
	.rst(SYNTHESIZED_WIRE_10),
	.en(SYNTHESIZED_WIRE_11),
	.in(SYNTHESIZED_WIRE_12),
	.out(SYNTHESIZED_WIRE_18));
	defparam	b2v_inst14.N = 8;



reg_w_rst_en	b2v_inst16(
	.clk(CLK),
	.rst(SYNTHESIZED_WIRE_13),
	.en(SYNTHESIZED_WIRE_14),
	.in(SYNTHESIZED_WIRE_15),
	.out(WriteData));
	defparam	b2v_inst16.N = 8;





mux_2x1	b2v_inst2(
	.sel(Add0),
	.in0(SYNTHESIZED_WIRE_16),
	.in1(SYNTHESIZED_WIRE_17),
	.out(SYNTHESIZED_WIRE_1));
	defparam	b2v_inst2.N = 8;


mux_2x1	b2v_inst20(
	.sel(ALUSrcA),
	.in0(SYNTHESIZED_WIRE_18),
	.in1(PC),
	.out(SYNTHESIZED_WIRE_16));
	defparam	b2v_inst20.N = 8;







const_val_generator	b2v_inst8(
	.output_data(SYNTHESIZED_WIRE_5));
	defparam	b2v_inst8.const_val = 2;
	defparam	b2v_inst8.data_W = 8;



reg_w_rst_en	b2v_IRRegister(
	.clk(CLK),
	.rst(SYNTHESIZED_WIRE_19),
	.en(IRWrite),
	.in(rd),
	.out(IROut));
	defparam	b2v_IRRegister.N = 16;


reg_w_rst_en	b2v_LR(
	.clk(CLK),
	.rst(SYNTHESIZED_WIRE_20),
	.en(LRWrite),
	.in(PC),
	.out(SYNTHESIZED_WIRE_0));
	defparam	b2v_LR.N = 8;


reg_w_rst_en	b2v_PC_inst(
	.clk(CLK),
	.rst(PCReset),
	.en(PCWrite),
	.in(SYNTHESIZED_WIRE_21),
	.out(PC));
	defparam	b2v_PC_inst.N = 8;


mux_2x1	b2v_PCSourceSelect(
	.sel(PCSource),
	.in0(result),
	.in1(data),
	.out(SYNTHESIZED_WIRE_21));
	defparam	b2v_PCSourceSelect.N = 8;


regFile8	b2v_register_file(
	.WE3(RegWrite),
	.CLK(CLK),
	.A1(SYNTHESIZED_WIRE_22),
	.A2(SYNTHESIZED_WIRE_23),
	.A3(IROut[7:5]),
	.R7(result),
	.WD3(result),
	.R0_out(R0_OUT),
	.RD1(SYNTHESIZED_WIRE_12),
	.RD2(SYNTHESIZED_WIRE_15));
	defparam	b2v_register_file.W = 8;

assign	flags = alu_flags;
assign	opcode = IROut;

endmodule
