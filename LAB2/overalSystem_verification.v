module overalSystem_verification(clk,i_OP_sig, i_load_sig,i_comp_sig, i_clr_sig, data_in_sig, out_0_sig, out_1_sig, ERR);

input clk, i_load_sig, i_comp_sig, i_clr_sig;
input [2:0] i_OP_sig;
input [3:0] data_in_sig;
output [3:0] out_0_sig, out_1_sig;
output ERR;

wire [2:0] op_out_sig;
wire [1:0] alu_src_b_sel_sig, alu_src_a_sel_sig, R0_in_mux_sel_sig, R1_in_mux_sel_sig;

wire Qn_sig, Q_in_mux_sel_sig, r0_en_sig, r0_rst_sig, r1_en_sig, r1_rst_sig, Q_rst_sig, Q_par_ser_sig, Q_shr_l_sig, acc_shr_l_sig,acc_rst_sig, acc_par_ser_sig, ovf_rst_sig;

controller controller_inst
(
	.clk(clk) ,	// input  clk_sig
	.i_OP(i_OP_sig[2:0]) ,	// input [2:0] i_OP_sig
	.i_load(i_load_sig) ,	// input  i_load_sig
	.i_comp(i_comp_sig) ,	// input  i_comp_sig
	.i_clr(i_clr_sig) ,	// input  i_clr_sig
	.i_QN(Qn_sig) ,	// input  i_QN_sig
	.i_R1(out_1_sig[3:0]) ,	// input [W-1:0] i_R1_sig
	.op_out(op_out_sig[2:0]) ,	// output [2:0] op_out_sig
	.alu_src_b_sel(alu_src_b_sel_sig[1:0]) ,	// output [1:0] alu_src_b_sel_sig
	.alu_src_a_sel(alu_src_a_sel_sig[1:0]) ,	// output [1:0] alu_src_a_sel_sig
	.R0_in_mux_sel(R0_in_mux_sel_sig[1:0]) ,	// output [1:0] R0_in_mux_sel_sig
	.R1_in_mux_sel(R1_in_mux_sel_sig[1:0]) ,	// output [1:0] R1_in_mux_sel_sig
	.Q_in_mux_sel(Q_in_mux_sel_sig) ,	// output  Q_in_mux_sel_sig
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
	.ovf_rst(ovf_rst_sig) 	// output  ovf_rst_sig
);

defparam controller_inst.W = 4;



ArithmeticLogicUnitDatapath ArithmeticLogicUnitDatapath_inst
(
	.OP(op_out_sig[2:0]) ,	// input [2:0] OP_sig
	.alu_src_b_sel(alu_src_b_sel_sig[1:0]) ,	// input [1:0] alu_src_b_sel_sig
	.alu_src_a_sel(alu_src_a_sel_sig[1:0]) ,	// input [1:0] alu_src_a_sel_sig
	.data_in(data_in_sig) ,	// input [3:0] data_in_sig
	.CLK(clk) ,	// input  CLK_sig
	.R0_in_mux_sel(R0_in_mux_sel_sig[1:0]) ,	// input [1:0] R0_in_mux_sel_sig
	.R1_in_mux_sel(R1_in_mux_sel_sig[1:0]) ,	// input [1:0] R1_in_mux_sel_sig
	.Q_in_mux_sel(Q_in_mux_sel_sig) ,	// input  Q_in_mux_sel_sig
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
	.ERR(ERR)
);

defparam ArithmeticLogicUnitDatapath_inst.GW = 4;

endmodule
