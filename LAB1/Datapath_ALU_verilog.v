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
// CREATED		"Sun Mar 27 17:09:23 2022"

module Datapath_ALU_verilog(	CLK,
	reset,
	ALU_MUX_Sel,
	INCREMENT,
	R1_select,
	ACC_PAR_SER,
	acc_shfr,
	Q_PAR_SER,
	q_shfr,
	I,
	R0_in,
	acc_out,
	ALU_out,
	q_out,
	R1_out
);


input wire	CLK;
input wire	reset;
input wire	ALU_MUX_Sel;
input wire	INCREMENT;
input wire	R1_select;
input wire	ACC_PAR_SER;
input wire	acc_shfr;
input wire	Q_PAR_SER;
input wire	q_shfr;
input wire	[2:0] I;
input wire	[3:0] R0_in;
output wire	[3:0] acc_out;
output wire	[3:0] ALU_out;
output wire	[3:0] q_out;
output wire	[3:0] R1_out;

wire	[3:0] in0;
wire	SYNTHESIZED_WIRE_0;
wire	[3:0] SYNTHESIZED_WIRE_8;
wire	[3:0] SYNTHESIZED_WIRE_3;
wire	[3:0] SYNTHESIZED_WIRE_4;
wire	[3:0] SYNTHESIZED_WIRE_5;
wire	[3:0] SYNTHESIZED_WIRE_7;

assign	acc_out = SYNTHESIZED_WIRE_3;
assign	ALU_out = SYNTHESIZED_WIRE_8;




reg_w_shft	b2v_ACC(
	.clk(CLK),
	.rst(reset),
	.par_ser(ACC_PAR_SER),
	.shftr_l(acc_shfr),
	
	.s_in_r(SYNTHESIZED_WIRE_0),
	.p_in(SYNTHESIZED_WIRE_8),
	
	
	.p_out(SYNTHESIZED_WIRE_3));
	defparam	b2v_ACC.N = 4;


mux_2x1	b2v_inst(
	.sel(R1_select),
	.in0(SYNTHESIZED_WIRE_8),
	.in1(SYNTHESIZED_WIRE_3),
	.out(SYNTHESIZED_WIRE_7));
	defparam	b2v_inst.N = 4;


ALU	b2v_inst0(
	.A(SYNTHESIZED_WIRE_4),
	.B(SYNTHESIZED_WIRE_5),
	.I(I),
	
	
	
	
	.F(SYNTHESIZED_WIRE_8));
	defparam	b2v_inst0.W = 4;


mux_2x1	b2v_inst3(
	.sel(ALU_MUX_Sel),
	.in0(in0),
	
	.out(SYNTHESIZED_WIRE_4));
	defparam	b2v_inst3.N = 4;



reg_w_shft	b2v_Q(
	.clk(CLK),
	.rst(reset),
	.par_ser(Q_PAR_SER),
	.shftr_l(q_shfr),
	
	
	.p_in(SYNTHESIZED_WIRE_8),
	
	.s_out_r(SYNTHESIZED_WIRE_0),
	.p_out(q_out));
	defparam	b2v_Q.N = 4;


reg_w_sync_reset	b2v_R0(
	.clk(CLK),
	.rst(reset),
	.in(R0_in),
	.out(SYNTHESIZED_WIRE_5));
	defparam	b2v_R0.N = 4;


reg_w_sync_reset	b2v_R1(
	.clk(CLK),
	.rst(reset),
	.in(SYNTHESIZED_WIRE_7),
	.out(R1_out));
	defparam	b2v_R1.N = 4;

assign	in0[3:1] = 3'b000;
assign	in0[0] = INCREMENT;

endmodule


//// TESTBENCH

module Datapath_ALU_verilog_tb();

	reg 	CLK,reset,ALU_MUX_Sel,INCREMENT;
	reg 	[2:0] I;
	reg 	[3:0] R0_in;
	wire	[3:0] R1_out;
	reg 	[3:0] R1_out_gt;
	wire 	[3:0] alu_out;
	reg 	R1_select;
	reg  	ACC_PAR_SER, acc_shfr, Q_PAR_SER, q_shfr;
	wire	[3:0] acc_out, q_out;
	reg 	[2:0] dummy;
	
	initial
		begin
		R0_in = 4'b1111;
		I = 3'b000;
		INCREMENT = 0;
		ALU_MUX_Sel = 0;
		reset = 0;
		end
	
	Datapath_ALU_verilog dp(.CLK(CLK),
	.reset(reset),
	.ALU_MUX_Sel(ALU_MUX_Sel),
	.INCREMENT(INCREMENT),
	.I(I),
	.R0_in(R0_in),
	.R1_out(R1_out), .ALU_out(alu_out), .R1_select(R1_select),
	.ACC_PAR_SER(ACC_PAR_SER), .acc_shfr(acc_shfr), .Q_PAR_SER(Q_PAR_SER), .q_shfr(q_shfr),
	.acc_out(acc_out), .q_out(q_out));
	
	reg [4:0] vectornum, errors;
	reg [30:0] testvectors[25:0];
	
	always
		begin
		CLK = 1; #5; CLK = 0; #5;
		end
		
		// initial block for the beginning of the test
	initial
		begin
		$readmemh("datapath_ALU.tv", testvectors); // maybe memh for hex
		vectornum = 0; errors = 0;
		end
		
		// apply test vectors on rising edge of clk
	always @(posedge CLK)
		begin
		#1; {dummy, R1_select, INCREMENT, I, R0_in, R1_out_gt, ACC_PAR_SER, acc_shfr, Q_PAR_SER, q_shfr} = testvectors[vectornum];
		end
		
	always @(negedge CLK)
		begin
		
//		if (~reset)	// skip during reset pulse
//			begin
//			if( {n,z,v,c,f} != {N,Z,OVF,C_out,F})
//				begin
//				$display("Error: A = %d, B = %d, I = %d", A, B, I);
//				$display("Outputs = %h (%h expected)", {n,z,v,c,f}, {N,Z,OVF,C_out,F}); // %h for hex
//				errors = errors + 1;
//				end
//			end
//			
		// increment array index and read next test vector
		vectornum = vectornum + 1;
		if (testvectors[vectornum] === 5'bx)
			begin
			$display("%d test completed with %d errors", vectornum, errors);
			$stop;
			end
		
		end
endmodule

