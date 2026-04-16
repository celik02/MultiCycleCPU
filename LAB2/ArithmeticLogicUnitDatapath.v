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
// CREATED		"Sun Apr 17 22:01:20 2022"

module ArithmeticLogicUnitDatapath(
	CLK,
	acc_rst,
	acc_par_ser,
	r0_en,
	r0_rst,
	r1_en,
	r1_rst,
	Q_rst,
	Q_par_ser,
	Q_shr_l,
	acc_shr_l,
	ovf_rst,
	acc_en,
	alu_src_a_sel,
	alu_src_b_sel,
	data_in,
	OP,
	Q_in_mux_sel,
	R0_in_mux_sel,
	R1_in_mux_sel,
	Qn,
	ERR,
	acc_outExt,
	out_0,
	out_1,
	q_outExt
);

parameter	GW = 4;

input wire	CLK;
input wire	acc_rst;
input wire	acc_par_ser;
input wire	r0_en;
input wire	r0_rst;
input wire	r1_en;
input wire	r1_rst;
input wire	Q_rst;
input wire	Q_par_ser;
input wire	Q_shr_l;
input wire	acc_shr_l;
input wire	ovf_rst;
input wire	acc_en;
input wire	[1:0] alu_src_a_sel;
input wire	[1:0] alu_src_b_sel;
input wire	[3:0] data_in;
input wire	[2:0] OP;
input wire	[1:0] Q_in_mux_sel;
input wire	[1:0] R0_in_mux_sel;
input wire	[1:0] R1_in_mux_sel;
output wire	Qn;
output wire	ERR;
output wire	[3:0] acc_outExt;
output wire	[3:0] out_0;
output wire	[3:0] out_1;
output wire	[3:0] q_outExt;

wire	[3:0] acc_out;
wire	[3:0] alu_out;
wire	[1:0] flag;
wire	ovf;
wire	[3:0] Q_out;
wire	[3:0] r0_out;
wire	[3:0] r1_out;
wire	SYNTHESIZED_WIRE_0;
wire	SYNTHESIZED_WIRE_1;
wire	[3:0] SYNTHESIZED_WIRE_2;
wire	[3:0] SYNTHESIZED_WIRE_3;
reg	DFF_inst9;
wire	[0:3] SYNTHESIZED_WIRE_4;
wire	SYNTHESIZED_WIRE_5;
wire	[3:0] SYNTHESIZED_WIRE_6;
wire	[3:0] SYNTHESIZED_WIRE_7;
wire	[3:0] SYNTHESIZED_WIRE_8;

assign	ERR = DFF_inst9;
assign	SYNTHESIZED_WIRE_4 = 0;




reg_w_shft	b2v_ACC(
	.clk(SYNTHESIZED_WIRE_0),
	.rst(acc_rst),
	.par_ser(acc_par_ser),
	.shftr_l(acc_shr_l),
	.s_in_l(SYNTHESIZED_WIRE_1),
	
	.p_in(alu_out),
	
	
	.p_out(acc_out));
	defparam	b2v_ACC.N = 4;


ALU	b2v_inst(
	.A(SYNTHESIZED_WIRE_2),
	.B(SYNTHESIZED_WIRE_3),
	.I(OP),
	
	.OVF(ovf),
	
	
	.F(alu_out));
	defparam	b2v_inst.W = 4;


mux_4x1	b2v_inst1(
	.in0(data_in),
	.in1(alu_out),
	.in2(Q_out),
	
	.sel(R0_in_mux_sel),
	.out(SYNTHESIZED_WIRE_7));
	defparam	b2v_inst1.N = 4;

assign	SYNTHESIZED_WIRE_1 = DFF_inst9 ^ acc_out[3];


mux_4x1	b2v_inst11(
	.in0(r1_out),
	.in1(alu_out),
	.in2(Q_out),
	
	.sel(Q_in_mux_sel),
	.out(SYNTHESIZED_WIRE_6));
	defparam	b2v_inst11.N = 4;

assign	SYNTHESIZED_WIRE_5 =  ~ovf_rst;



mux_4x1	b2v_inst2(
	.in0(r0_out),
	.in1(alu_out),
	.in2(acc_out),
	
	.sel(R1_in_mux_sel),
	.out(SYNTHESIZED_WIRE_8));
	defparam	b2v_inst2.N = 4;


mux_4x1	b2v_inst3(
	.in0(r0_out),
	.in1(r1_out),
	.in2(SYNTHESIZED_WIRE_4),
	
	.sel(alu_src_a_sel),
	.out(SYNTHESIZED_WIRE_2));
	defparam	b2v_inst3.N = 4;


mux_4x1	b2v_inst4(
	.in0(r0_out),
	.in1(r1_out),
	.in2(acc_out),
	
	.sel(alu_src_b_sel),
	.out(SYNTHESIZED_WIRE_3));
	defparam	b2v_inst4.N = 4;


reg_w_rst_en	b2v_inst5(
	.clk(CLK)
	
	
	
	);
	defparam	b2v_inst5.N = 2;

assign	SYNTHESIZED_WIRE_0 = CLK & acc_en;


always@(posedge CLK or negedge SYNTHESIZED_WIRE_5)
begin
if (!SYNTHESIZED_WIRE_5)
	begin
	DFF_inst9 <= 0;
	end
else
	begin
	DFF_inst9 <= ovf;
	end
end


reg_w_shft	b2v_Q(
	.clk(CLK),
	.rst(Q_rst),
	.par_ser(Q_par_ser),
	.shftr_l(Q_shr_l),
	.s_in_l(acc_out[0]),
	
	.p_in(SYNTHESIZED_WIRE_6),
	
	
	.p_out(Q_out));
	defparam	b2v_Q.N = 4;


reg_w_rst_en	b2v_R0(
	.clk(CLK),
	.rst(r0_rst),
	.en(r0_en),
	.in(SYNTHESIZED_WIRE_7),
	.out(r0_out));
	defparam	b2v_R0.N = 4;


reg_w_rst_en	b2v_R1(
	.clk(CLK),
	.rst(r1_rst),
	.en(r1_en),
	.in(SYNTHESIZED_WIRE_8),
	.out(r1_out));
	defparam	b2v_R1.N = 4;

assign	Qn = Q_out[0];
assign	acc_outExt = acc_out;
assign	out_0 = r0_out;
assign	out_1 = r1_out;
assign	q_outExt = Q_out;

endmodule
