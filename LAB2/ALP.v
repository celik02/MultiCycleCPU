module ALP(clk,i_OP_sig, i_load_sig,i_comp_sig, i_clr_sig, data_in_sig, out_0_sig, out_1_sig, ERR, WSTATE, WMULL_STATE, acc_out, q_out, Qn_sig, WSC);

input clk, i_load_sig, i_comp_sig, i_clr_sig;
input [2:0] i_OP_sig;
input [3:0] data_in_sig;
output [3:0] out_0_sig, out_1_sig;
output ERR;
output [1:0] WSTATE;
output [2:0] WMULL_STATE; 
output [3:0] acc_out, q_out;
output Qn_sig; 
output [3:0] WSC;

wire [2:0] op_out_sig;
wire [1:0] alu_src_b_sel_sig, alu_src_a_sel_sig, R0_in_mux_sel_sig, R1_in_mux_sel_sig, Q_in_mux_sel_sig;

wire Qn_sig, r0_en_sig, r0_rst_sig, r1_en_sig, r1_rst_sig, Q_rst_sig, Q_par_ser_sig, Q_shr_l_sig, acc_shr_l_sig,acc_rst_sig, acc_par_ser_sig, ovf_rst_sig;
wire q_en_sig, acc_en_sig;



controller controller_inst
(
	.clk(clk) ,	// input  clk_sig
	.i_OP(i_OP_sig[2:0]) ,	// input [2:0] i_OP_sig
	.i_load(i_load_sig) ,	// input  i_load_sig
	.i_comp(i_comp_sig) ,	// input  i_comp_sig
	.i_clr(i_clr_sig) ,	// input  i_clr_sig
//	.i_QN(Qn_sig) ,	// input  i_QN_sig
	.i_R1(out_1_sig[3:0]) ,	// input [W-1:0] i_R1_sig
	.op_out(op_out_sig[2:0]) ,	// output [2:0] op_out_sig
	.alu_src_b_sel(alu_src_b_sel_sig[1:0]) ,	// output [1:0] alu_src_b_sel_sig
	.alu_src_a_sel(alu_src_a_sel_sig[1:0]) ,	// output [1:0] alu_src_a_sel_sig
	.R0_in_mux_sel(R0_in_mux_sel_sig[1:0]) ,	// output [1:0] R0_in_mux_sel_sig
	.R1_in_mux_sel(R1_in_mux_sel_sig[1:0]) ,	// output [1:0] R1_in_mux_sel_sig
	.Q_in_mux_sel(Q_in_mux_sel_sig[1:0]) ,	// output  Q_in_mux_sel_sig
	.r0_en(r0_en_sig) ,	// output  r0_en_sig
	.r0_rst(r0_rst_sig) ,	// output  r0_rst_sig
	.r1_en(r1_en_sig) ,	// output  r1_en_sig
	.r1_rst(r1_rst_sig) ,	// output  r1_rst_sig
	.Q_rst(Q_rst_sig) ,	// output  Q_rst_sig
	.Q_par_ser(Q_par_ser_sig) ,	// output  Q_par_ser_sig
	.Q_shr_l(Q_shr_l_sig) ,	// output  Q_shr_l_sig
	.acc_shr_l(acc_shr_l_sig) ,	// output  acc_shr_l_sig
	.acc_rst(acc_rst_sig) ,	// output  acc_rst_sig
	.acc_par_ser(acc_par_ser_sig) ,	// output  acc_par_ser_sig
	.ovf_rst(ovf_rst_sig), 	// output  ovf_rst_sig
	.WSTATE(WSTATE),
	.WMUL_STATE(WMULL_STATE[2:0]),
	.q_en(q_en_sig) ,	// input  q_en_sig
	.acc_en(acc_en_sig), 	// input  acc_en_sig
	.WSC(WSC[3:0]),
	.q_out(q_out[3:0])
);

defparam controller_inst.W = 4;



ArithmeticLogicUnitDatapath_verilog ArithmeticLogicUnitDatapath_inst
(
	.OP(op_out_sig[2:0]) ,	// input [2:0] OP_sig
	.alu_src_b_sel(alu_src_b_sel_sig[1:0]) ,	// input [1:0] alu_src_b_sel_sig
	.alu_src_a_sel(alu_src_a_sel_sig[1:0]) ,	// input [1:0] alu_src_a_sel_sig
	.data_in(data_in_sig) ,	// input [3:0] data_in_sig
	.CLK(clk) ,	// input  CLK_sig
	.R0_in_mux_sel(R0_in_mux_sel_sig[1:0]) ,	// input [1:0] R0_in_mux_sel_sig
	.R1_in_mux_sel(R1_in_mux_sel_sig[1:0]) ,	// input [1:0] R1_in_mux_sel_sig
	.Q_in_mux_sel(Q_in_mux_sel_sig[1:0]) ,	// input  Q_in_mux_sel_sig
	.acc_rst(acc_rst_sig) ,	// input  acc_rst_sig
	.acc_par_ser(acc_par_ser_sig) ,	// input  acc_par_ser_sig
	.r0_en(r0_en_sig) ,	// input  r0_en_sig
	.r0_rst(r0_rst_sig) ,	// input  r0_rst_sig
	.r1_en(r1_en_sig) ,	// input  r1_en_sig
	.r1_rst(r1_rst_sig) ,	// input  r1_rst_sig
	.Q_rst(Q_rst_sig) ,	// input  Q_rst_sig
	.Q_par_ser(Q_par_ser_sig) ,	// input  Q_par_ser_sig
	.Q_shr_l(Q_shr_l_sig) ,	// input  Q_shr_l_sig
	.acc_shr_l(acc_shr_l_sig) ,	// input  acc_shr_l_sig
	.ovf_rst(ovf_rst_sig) ,	// input  ovf_rst_sig
	.out_0(out_0_sig[3:0]) ,	// output [GW-1:0] out_0_sig
	.out_1(out_1_sig[3:0]) ,	// output [GW-1:0] out_1_sig
	.Qn(Qn_sig), 	// output  Qn_sig
	.ERR(ERR),
	.acc_outExt(acc_out[3:0]),
	.q_outExt(q_out[3:0]),
//	.q_en(q_en_sig) ,	// input  q_en_sig
	.acc_en(acc_en_sig) 	// input  acc_en_sig
);

defparam ArithmeticLogicUnitDatapath_inst.GW = 4;

endmodule

////##### TESTBENCH ######/////

module  ALP_tb();


	reg clk, i_load_sig, i_comp_sig, i_clr_sig;
	wire [3:0] out_0_sig, out_1_sig;
	wire ERR_sig;
	reg [2:0] i_OP_sig; 
	reg [3:0] data_in_sig; 
	reg pH; // just as a place holder
	wire [1:0] STATE;
	wire [2:0] WMULL_STATE;
	wire [3:0] acc_out, q_out; 
	wire Qn_sig;
	wire [3:0] WSC; 
	


	reg [10:0] vectornum;
	reg [30:0] testvectors[150:0];
	
	ALP ALP_inst
(
	.clk(clk) ,	// input  clk_sig
	.i_OP_sig(i_OP_sig[2:0]) ,	// input [2:0] i_OP_sig_sig
	.i_load_sig(i_load_sig) ,	// input  i_load_sig_sig
	.i_comp_sig(i_comp_sig) ,	// input  i_comp_sig_sig
	.i_clr_sig(i_clr_sig) ,	// input  i_clr_sig_sig
	.data_in_sig(data_in_sig[3:0]) ,	// input [3:0] data_in_sig_sig
	.out_0_sig(out_0_sig[3:0]) ,	// output [3:0] out_0_sig_sig
	.out_1_sig(out_1_sig[3:0]) ,	// output [3:0] out_1_sig_sig
	.ERR(ERR_sig), 	// output  ERR_sig
	.WSTATE(STATE),
	.WMULL_STATE(WMULL_STATE[2:0]),
	.acc_out(acc_out[3:0]),
	.q_out(q_out[3:0]),
	.Qn_sig(Qn_sig),
	.WSC(WSC[3:0])
);
	
	// clock generation
	always
		begin
		clk = 1; #5; clk = 0; #5;
		end
		
	// initial block for the beginning of the test
	initial
		begin
		$readmemh("alp_test.tv", testvectors); // maybe memh for hex
		vectornum = 0;
		end
	
	// apply test vectors on rising edge of clk
	always @(posedge clk)
		begin
		#1; {i_load_sig, i_clr_sig, i_comp_sig, pH, i_OP_sig, data_in_sig } = testvectors[vectornum];
		end
		
	// check results on falling edge of clk
	always @(negedge clk)
		begin
					
		// increment array index and read next test vector
		vectornum = vectornum + 1;
//		if (testvectors[vectornum] === 4'bx)
//			begin
//			$stop;
//			end
		
		end


endmodule
