module MultiCycleCPU(RUN, RESET, R0_out, CLK);
input RUN, RESET, CLK;
output [7:0] R0_out;

wire [15:0] opcode_sig;
wire [1:0] flags_sig, AdrSrc_sig , ALUSrcB_sig,  ResultSrc_sig;
wire [2:0] ALUControl_sig;
wire IRWrite_sig, PCSource_sig, LRWrite_sig, PCWrite_sig, RegSrc0_sig, ALUSrcA_sig,ImmSrc_sig;
wire Add0_sig, MemWrite_sig, RegWrite_sig, PCReset_sig, RegSrc1_sig;


MultiCycleControl MultiCycleControl_inst
(
	.opcode(opcode_sig[15:0]) ,	// input [15:0] opcode_sig
	.flags(flags_sig[1:0]) ,	// input [1:0] flags_sig
	.CLK(CLK) ,	// input  CLK_sig
	.RUN(RUN) ,	// input  RUN_sig
	.RESET(RESET) ,	// input  RESET_sig
	.IRWrite(IRWrite_sig) ,	// output  IRWrite_sig
	.AdrSrc(AdrSrc_sig[1:0]) ,	// output [1:0] AdrSrc_sig
	.PCSource(PCSource_sig) ,	// output  PCSource_sig
	.LRWrite(LRWrite_sig) ,	// output  LRWrite_sig
	.PCWrite(PCWrite_sig) ,	// output  PCWrite_sig
	.RegSrc0(RegSrc0_sig) ,	// output  RegSrc0_sig
	.ALUSrcA(ALUSrcA_sig) ,	// output  ALUSrcA_sig
	.ImmSrc(ImmSrc_sig) ,	// output  ImmSrc_sig
	.Add0(Add0_sig) ,	// output  Add0_sig
	.ALUSrcB(ALUSrcB_sig[1:0]) ,	// output [1:0] ALUSrcB_sig
	.MemWrite(MemWrite_sig) ,	// output  MemWrite_sig
	.RegWrite(RegWrite_sig) ,	// output  RegWrite_sig
	.ALUControl(ALUControl_sig[2:0]) ,	// output [2:0] ALUControl_sig
	.PCReset(PCReset_sig) ,	// output  PCReset_sig
	.RegSrc1(RegSrc1_sig) ,	// output  RegSrc1_sig
	.ResultSrc(ResultSrc_sig) 	// output [1:0] ResultSrc_sig
);

defparam MultiCycleControl_inst.FETCH = 'b000;
defparam MultiCycleControl_inst.DECODE = 'b001;
defparam MultiCycleControl_inst.EXECUTE1 = 'b010;
defparam MultiCycleControl_inst.EXECUTE2 = 'b011;
defparam MultiCycleControl_inst.EXECUTE3 = 'b100;
defparam MultiCycleControl_inst.ENDOF = 'b111;


MultiCycleDatapath_verilog MultiCycleDatapath_inst
(
	.CLK(CLK) ,	// input  CLK_sig
	.IRWrite(IRWrite_sig) ,	// input  IRWrite_sig
	.AdrSrc(AdrSrc_sig[1:0]) ,	// input [1:0] AdrSrc_sig
	.PCSource(PCSource_sig) ,	// input  PCSource_sig
	.LRWrite(LRWrite_sig) ,	// input  LRWrite_sig
	.PCWrite(PCWrite_sig) ,	// input  PCWrite_sig
	.RegSrc0(RegSrc0_sig) ,	// input  RegSrc0_sig
	.ALUSrcA(ALUSrcA_sig) ,	// input  ALUSrcA_sig
	.ImmSrc(ImmSrc_sig) ,	// input  ImmSrc_sig
	.ALUSrcB(ALUSrcB_sig[1:0]) ,	// input [1:0] ALUSrcB_sig
	.MemWrite(MemWrite_sig) ,	// input  MemWrite_sig
	.RegWrite(RegWrite_sig) ,	// input  RegWrite_sig
	.ALUControl(ALUControl_sig[2:0]) ,	// input [2:0] ALUControl_sig
	.PCReset(PCReset_sig) ,	// input  PCReset_sig
	.RegSrc1(RegSrc1_sig) ,	// input  RegSrc1_sig
	.Add0(Add0_sig) ,	// input  Add0_sig
	.R0_OUT(R0_out[7:0]), 	// output [7:0] R0_OUT_sig
	.opcode(opcode_sig[15:0]), 	// output [15:0] opcode_sig
	.flags(flags_sig[1:0]), 	// output [1:0] flags_sig
	.ResultSrc(ResultSrc_sig)	// input [1:0] ResultSrc_sig
);

endmodule


module MultiCycleCPU_tb();

reg RUN=1'b1;
reg RESET, clk;
wire [7:0] r0_out;

MultiCycleCPU dut(.RUN(RUN), .RESET(RESET), .R0_out(r0_out), .CLK(clk));

always
	begin
	clk = 1; #5; clk = 0; #5;
	end

initial
	begin
		RESET= 1; #10;
		RESET = 0;
	end

endmodule
