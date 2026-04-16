module single_cycle_processor(clk, outReg1);

input clk;

output [31:0] outReg1; // outReg2;  // for demostration just least significant bit will be used.
wire [2:0] ALUControl_sig;
wire RegSrc_sig, MemToReg_sig, WE3_reg_sig, WE_data_sig, ALUSrcB_sig, ALUSrcA_sig, ZFlag_sig;
wire [31:0] instruction_out_sig, Aluresult_sig, DataOut_sig;
DataPath_verilog DataPath_inst
(
	.CLK(clk) ,	// input  CLK_sig
	.RegSrc(RegSrc_sig) ,	// input  RegSrc_sig
	.ALUControl(ALUControl_sig[2:0]) ,	// input [2:0] ALUControl_sig
	.MemToReg(MemToReg_sig) ,	// input  MemToReg_sig
	.WE3_reg(WE3_reg_sig) ,	// input  WE3_reg_sig
	.WE_dataMem(WE_data_sig) ,	// input  WE_dataMem_sig
	.ALUSrcB(ALUSrcB_sig) ,	// input  ALUSrcB_sig
	.ALUSrcA(ALUSrcA_sig) ,	// input  ALUSrcA_sig
	.ZFlag(ZFlag_sig) ,	// output  ZFlag_sig
	.RD1(outReg1[31:0]) ,	// output [31:0] RD1_sig
//	.PC_(PC__sig) ,	// output [31:0] PC__sig
//	.pc4_(pc4__sig) ,	// output [31:0] pc4__sig
	.instruction_out(instruction_out_sig[31:0]) ,	// output [31:0] instruction_out_sig
	.Aluresult(Aluresult_sig[31:0]) ,	// output [31:0] Aluresult_sig
	.DataOut(DataOut_sig[31:0]) 	// output [31:0] DataOut_sig
);


controller_single_cycle controller_single_cycle_inst
(
	.op(instruction_out_sig[27:26]) ,	// input [1:0] op_sig
	.funct5(instruction_out_sig[25:20]) ,	// input [5:0] funct5_sig
	.WE3_reg(WE3_reg_sig) ,	// output  WE3_reg_sig
	.RegSrc(RegSrc_sig) ,	// output  RegSrc_sig
	.WE_data(WE_data_sig) ,	// output  WE_data_sig
	.ALUSrcA(ALUSrcA_sig) ,	// output  ALUSrcA_sig
	.ALUSrcB(ALUSrcB_sig) ,	// output  ALUSrcB_sig
	.ALUControl(ALUControl_sig[2:0]) ,	// output [2:0] ALUControl_sig
	.MemToReg(MemToReg_sig) 	// output  MemToReg_sig
);

defparam controller_single_cycle_inst.DATAPROC = 'b00;
defparam controller_single_cycle_inst.MEMORY = 'b01;



endmodule


module single_cycle_processor_tb();

	reg clk;
	wire [31:0] outReg1, outReg2;
	
	single_cycle_processor dut(.clk(clk), .outReg1(outReg1));
	
	always
		begin
		clk = 0; #5; clk = 1; #5;
		end
		

endmodule
