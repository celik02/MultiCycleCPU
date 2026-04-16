module MultiCycleControl(opcode, flags, CLK, RUN, RESET,  IRWrite, AdrSrc, PCSource,
								LRWrite, PCWrite, RegSrc0, ALUSrcA, ImmSrc, Add0,
								ALUSrcB, MemWrite, RegWrite, ALUControl, PCReset, RegSrc1, ResultSrc);
input CLK, RUN, RESET;
input [1:0] flags;  //0:Z, 1:C
input [15:0] opcode;

output reg IRWrite, PCSource, LRWrite, PCWrite, RegSrc0, ALUSrcA, ImmSrc, MemWrite, RegWrite, PCReset, RegSrc1, Add0;
output reg [1:0] AdrSrc, ALUSrcB, ResultSrc;
output reg [2:0] ALUControl;

reg [1:0] CFlags; // will keep the value of flags {C, Z}

parameter FETCH=3'b000, DECODE=3'b001, EXECUTE1=3'b010, EXECUTE2=3'b011, EXECUTE3=3'b100, ENDOF=3'b111;
reg [2:0] CSTATE = 3'b000;

// determine the next state
always @(posedge CLK)
begin
	if(RUN==1'b1)
	begin
		if(RESET == 1'b1)
			CSTATE <= FETCH;
		else if(opcode[15:0] == 16'hFFFF) //if END instruction is came stop the execution. 
			CSTATE <=ENDOF;
		else if(CSTATE == ENDOF)
			CSTATE<=ENDOF;
		else if(CSTATE == FETCH)
			CSTATE <= DECODE;
		else if(CSTATE == DECODE)
			CSTATE <= EXECUTE1;
		else if(CSTATE == EXECUTE1)
			begin
				if(opcode[15:11] == 5'b01000 || opcode[15:11] == 5'b01001 || opcode[15:12] == 4'b1010 ) // if instruction is STR, LDR or Branch indirect continue in execute cycle
					CSTATE<=EXECUTE2;
				else
					CSTATE <= FETCH;
			end
		else if(CSTATE == EXECUTE2)
			begin
				if(opcode[15:11] == 5'b01001)
					CSTATE <= EXECUTE3;
				else
					CSTATE <= FETCH;
			end
		else if(CSTATE == EXECUTE3)
			CSTATE <= FETCH;
	end

end

always @(posedge CLK)
	begin
		if((opcode[15:11] == 5'b00000 || opcode[15:11] == 5'b00001) & CSTATE == EXECUTE1  )
			CFlags = flags;
	end

always @(*)
begin
	Add0 = 1'b0;
	PCReset = 1'b0;
	LRWrite = 1'b0;
	MemWrite = 1'b0;
	RegWrite = 1'b0;
	
	// fetch state
	if(CSTATE==FETCH)
	begin
		MemWrite = 1'b0;
		IRWrite = 1'b1;
		PCWrite = 1'b1;
		RegWrite = 1'b0;
		ALUSrcA = 1'b1;
		ALUSrcB = 2'b10;
		ALUControl = 3'b000;
		ResultSrc = 2'b10;
		LRWrite = 1'b0;
		PCReset = RESET? 1'b1 : 1'b0;
		PCSource = 1'b0;
		AdrSrc = 2'b00;
		ImmSrc = 1'bx;
		RegSrc0 = 1'bx;
		RegSrc1 = 1'bx;
	end
	else if(CSTATE==DECODE)
	begin
		AdrSrc = 2'bxx;
		MemWrite = 1'b0;
		IRWrite = 1'b0;
		PCWrite = 1'b0;
		RegWrite = 1'b0;
		ALUSrcA = 1'b1;
		ALUSrcB = 2'b10;
		ALUControl = 3'b000;
		ResultSrc = 2'b10;
		PCReset = 1'b0;
		LRWrite = 1'b0;
		// instruction specific
		case(opcode[15:14])
		2'b00: // for data operations
			begin
				RegSrc0 = 1'b0;
				RegSrc1 = 1'b0;
				ImmSrc = 1'b0;
			end
		2'b01: // for memory operations
			begin
				ImmSrc = 1'b0;
				RegSrc0 = 1'b0;
				RegSrc1 = 1'b0;
				
				if(opcode[13:11] == 3'b000) // str
					begin
					RegSrc0 = 1'b0;
					RegSrc1 = 1'b1;
					end
				else if(opcode[13:11] == 3'b001) //ldr
					begin
					RegSrc0 = 1'b0;
					RegSrc1 = 1'b0;
					end
			end
		2'b10:
			begin
				ImmSrc = 1'b1;	
				if(opcode[13:12] == 2'b10)
					begin
					RegSrc0 = 1'b1;
					RegSrc1 = 1'b1;
					end
				else
					begin
					RegSrc0 = 1'b1;
					RegSrc1 = 1'b1;	
					end
			
			end
		 default:
			begin
				RegSrc0 = 1'b1;
				RegSrc1 = 1'bx;	
			end
		endcase
		
	end
	else if(CSTATE == EXECUTE1)
	begin
		case(opcode[15:14])
		2'b00:  //data processing instructions
			begin
				AdrSrc = 1'bx;
				PCWrite = 1'b0;
				MemWrite = 1'b0;
				IRWrite = 1'b0;
				RegSrc0 = 1'bx;
				RegSrc1 = 1'bx;
				RegWrite = 1'b1;
				ImmSrc = 1'b0;
				ALUSrcA = 1'b0;
				ALUControl = opcode[13:11];
				ResultSrc = 2'b10;
				LRWrite = 1'b0;
				PCSource = 1'b0;
			if(opcode[13:11] == 3'b110 || opcode[13:11] == 3'b111)
				begin
					ALUSrcB = 2'b01;
				end
			else
				begin
					ALUSrcB = 2'b00;
				end
			end
		2'b01:
			begin
			if(opcode[13:11] == 3'b001) //LDR alu result stored in register
				begin
					AdrSrc = 1'bx;
					PCWrite = 1'b0;
					MemWrite = 1'b0;
					IRWrite = 1'b0;
					RegSrc0 = 1'b0;
					RegSrc1 = 1'bx;
					RegWrite = 1'b0;
					ImmSrc = 1'b0;
					ALUSrcA = 1'b0;
					ALUSrcB = 2'b01;
					ALUControl = 3'b000;
					ResultSrc = 2'b00;
					LRWrite = 1'b0;
					PCSource = 1'b0;
				end
			else if(opcode[13:11] == 3'b000) // STR address stored in register
				begin
					AdrSrc = 1'bx;
					PCWrite = 1'b0;
					MemWrite = 1'b0;
					IRWrite = 1'b0;
					RegSrc0 = 1'bx;
					RegSrc1 = 1'b1;
					RegWrite = 1'b0;
					ImmSrc = 1'b0;
					ALUSrcA = 1'b0;
					ALUSrcB = 2'b01;
					ALUControl = 3'b000;
					ResultSrc = 2'b00;
					LRWrite = 1'b0;
					PCSource = 1'b0;
				end
			else if(opcode[13:11] == 3'b010) // Load immidiate to register
				begin
					AdrSrc = 1'bx;
					PCWrite = 1'b0;
					MemWrite = 1'b0;
					IRWrite = 1'b0;
					RegSrc0 = 1'bx;
					RegSrc1 = 1'bx;
					RegWrite = 1'b1;
					ImmSrc = 1'b0;
					ALUSrcA = 1'b0;
					ALUSrcB = 2'b01;
					ALUControl = 3'b000;
					ResultSrc = 2'b10;
					LRWrite = 1'b0;
					PCSource = 1'b0;
					Add0 = 1'b1;
				end
			end
		2'b10: // branch instructions
			begin
				case(opcode[13:12])
				2'b00:
					begin
						AdrSrc = 1'bx;
						PCWrite = 1'b1;
						MemWrite = 1'b0;
						IRWrite = 1'b0;
						RegWrite = 1'b0;
						ImmSrc = 1'b1;
						ALUSrcA = 1'b0;
						ALUSrcB = 2'b01; //imm
						ALUControl = 3'b000;
						ResultSrc = 2'b10;
						LRWrite = 1'b0;
						PCSource = 1'b0;
					end
				2'b01:
					begin
						AdrSrc = 1'bx;
						PCWrite = 1'b1;
						MemWrite = 1'b0;
						IRWrite = 1'b0;
						RegWrite = 1'b0;
						ImmSrc = 1'b1;
						ALUSrcA = 1'b0;
						ALUSrcB = 2'b01; //imm
						ALUControl = 3'b000;
						ResultSrc = 2'b10;
						LRWrite = 1'b1;
						PCSource = 1'b0;
						
					end
				2'b10:
					begin
						AdrSrc = 2'b11;
						PCWrite = 1'b0;
						MemWrite = 1'b0;
						IRWrite = 1'b0;
						RegWrite = 1'b0;
						ImmSrc = 1'b1;
						ALUSrcA = 1'bx;
						ALUSrcB = 1'bx;
						ALUControl = 3'b000;
						ResultSrc = 2'bxx;
						PCSource = 1'b0;
					end
				2'b11:
					begin
						AdrSrc = 1'bx;
						MemWrite = 1'b0;
						IRWrite = 1'b0;
						RegWrite = 1'b0;
						ImmSrc = 1'b1;
						ALUSrcA = 1'b0;
						ALUSrcB = 2'b01; //imm
						ALUControl = 3'b000;
						ResultSrc = 2'b10;
						LRWrite = 1'b0;
						PCSource = 1'b0;
						if(opcode[11:10] == 2'b00) // z==1 condition
							PCWrite = CFlags[0] ? 1'b1:1'b0;
						else if(opcode[11:10] == 2'b01) // Z==0
							PCWrite = ~CFlags[0] ? 1'b1:1'b0;
						else if(opcode[11:10] == 2'b10) // c==1
							PCWrite = CFlags[1] ? 1'b1:1'b0;
						else if(opcode[11:10] == 2'b11) // c==0
							PCWrite = ~CFlags[1] ? 1'b1:1'b0;
						
					end
				default:
					begin
						MemWrite = 1'b0;
						IRWrite = 1'b0;
						RegWrite = 1'b0;
						LRWrite = 1'b0;
						PCWrite = 1'b0;
						
					end
				endcase
			end
		default:
				begin
					MemWrite = 1'b0;
					IRWrite = 1'b0;
					RegWrite = 1'b0;
					LRWrite = 1'b0;
					PCWrite = 1'b0;
					
				end
		endcase
	
	end
	
	else if(CSTATE == EXECUTE2)
		begin
			if(opcode[15:11] == 5'b01001) // 2nd cycle of LDR
				begin
					PCWrite = 1'b0;
					IRWrite = 1'b0;
					PCWrite = 1'b0;
					RegWrite = 1'b0;
					ImmSrc = 1'b0;
					RegSrc0 = 1'b0;
					ALUSrcA = 1'b0;
					ALUSrcB = 2'b01;
					ALUControl = 3'b000;
					ResultSrc = 2'b00;
					AdrSrc = 2'b01;
					MemWrite = 1'b0;
					PCReset = 1'b0;
					LRWrite = 1'b0;
				end
			if(opcode[15:11] == 5'b01000) //2nd cycle of STR
				begin
					PCWrite = 0;
					AdrSrc = 2'b11;
					IRWrite = 0;
					RegWrite = 1'b0;
					ImmSrc = 1'b0;
					ALUSrcA = 1'b0;
					ALUControl = 3'b000;
					ALUSrcB = 2'b01;
					ResultSrc = 2'b00;
					MemWrite = 1'b1;
					PCReset = 1'b0;
					LRWrite = 1'b0;
				end
			if(opcode[15:12] == 4'b1010) //branch indirect cycle2
				begin
					PCSource = 1'b1;
					PCWrite = 1'b1;
					MemWrite = 1'b0;
					RegWrite = 1'b0;
					IRWrite = 1'b0;
					LRWrite = 1'b0;
					
				end
		end
	else if(CSTATE == EXECUTE3)
		begin
			if(opcode[15:11] == 5'b01001)
				begin
					PCWrite = 1'b0;
					IRWrite = 1'b0;
					PCWrite = 1'b0;
					RegWrite = 1'b1;
					ImmSrc = 1'b0;
					ALUSrcA = 1'b0;
					ALUSrcB = 2'b01;
					ALUControl = 3'b000;
					ResultSrc = 2'b01;
					AdrSrc = 2'b01;
					MemWrite = 1'b0;
					PCReset = 1'b0;
					LRWrite = 1'b0;
				end
		end
	
end

endmodule



//MultiCycleDatapath MultiCycleDatapath_inst
//(
//	.CLK(CLK_sig) ,	// input  CLK_sig
//	.IRWrite(IRWrite_sig) ,	// input  IRWrite_sig
//	.AdrSrc(AdrSrc_sig) ,	// input [1:0] AdrSrc_sig
//	.PCSource(PCSource_sig) ,	// input  PCSource_sig
//	.LRWrite(LRWrite_sig) ,	// input  LRWrite_sig
//	.PCWrite(PCWrite_sig) ,	// input  PCWrite_sig
//	.RegSrc0(RegSrc0_sig) ,	// input  RegSrc0_sig
//	.ALUSrcA(ALUSrcA_sig) ,	// input  ALUSrcA_sig
//	.ImmSrc(ImmSrc_sig) ,	// input  ImmSrc_sig
//	.ALUSrcB(ALUSrcB_sig) ,	// input [1:0] ALUSrcB_sig
//	.MemWrite(MemWrite_sig) ,	// input  MemWrite_sig
//	.RegWrite(RegWrite_sig) ,	// input  RegWrite_sig
//	.ALUControl(ALUControl_sig) ,	// input [2:0] ALUControl_sig
//	.PCReset(PCReset_sig) ,	// input  PCReset_sig
//	.RegSrc1(RegSrc1_sig) ,	// input  RegSrc1_sig
//	.Add0(Add0_sig) 	// input  Add0_sig
//);