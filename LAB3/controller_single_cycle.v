module controller_single_cycle(op, funct5, WE3_reg, RegSrc, WE_data, ALUSrcA, ALUSrcB, ALUControl, MemToReg);

input [1:0] op;
input [5:0] funct5;

output reg WE3_reg, RegSrc, WE_data, ALUSrcA, ALUSrcB,MemToReg;
output reg [2:0] ALUControl;

parameter DATAPROC=2'b00, MEMORY=2'b01;

always @(*)
	begin
		if(DATAPROC==op)
			begin
				case(funct5)
				6'b001000:  //ADD
					begin
						WE3_reg = 1'b1;
						ALUControl = 3'b000;
						ALUSrcB = 1'b0;
						RegSrc = 1'b0;
						WE_data = 1'b0;
						MemToReg = 1'b0;
						ALUSrcA = 1'b0;
					end
				6'b000100:  //SUB
					begin
						WE3_reg = 1'b1;
						ALUControl = 3'b001;
						ALUSrcB = 1'b0;
						
						RegSrc = 1'b0;
						WE_data = 1'b0;
						MemToReg = 1'b0;
						ALUSrcA = 1'b0;
					end
				6'b000000:  //AND
					begin
						WE3_reg = 1'b1;
						ALUControl = 3'b100;
						ALUSrcB = 1'b0;
						RegSrc = 1'b0;
						WE_data = 1'b0;
						MemToReg = 1'b0;
						ALUSrcA = 1'b0;
					end
				6'b011000:  //ORR
					begin
						WE3_reg = 1'b1;
						ALUControl = 3'b101;
						ALUSrcB = 1'b0;
						RegSrc = 1'b0;
						WE_data = 1'b0;
						MemToReg = 1'b0;
						ALUSrcA = 1'b0;
					end
					
				6'b011010:  //LSR & LSL   // they will be differentiated with the instruction's sh field
					begin
						WE3_reg = 1'b1;
						ALUControl = 3'b000;
						ALUSrcB = 1'b0;
						RegSrc = 1'b0;
						WE_data = 1'b0;
						MemToReg = 1'b0;
						ALUSrcA = 1'b1;
					end
					
				6'b010100:  //CMP
					begin
						WE3_reg = 1'b0;
						ALUControl = 3'b001;
						ALUSrcB = 1'b0;
						RegSrc = 1'b0;
						WE_data = 1'b0;
						MemToReg = 1'b0;
						ALUSrcA = 1'b0;
					end
					
				default:
					begin
						WE3_reg = 1'b0;
						ALUControl = 3'b000;
						ALUSrcB = 1'b0;
						RegSrc = 1'b0;
						WE_data = 1'b0;
						MemToReg = 1'b0;
						ALUSrcA = 1'b0;
					end
					
			endcase
			
			end
		else if(MEMORY==op)
			begin
				case(funct5[0])
				1'b1:  //LDR
					begin
						WE3_reg = 1'b1;
						ALUControl = 3'b000;
						ALUSrcB = 1'b1;
						RegSrc = 1'b0;
						WE_data = 1'b0;
						MemToReg = 1'b1;
						ALUSrcA = 1'b0;
					end
					
				1'b0:		//STR
					begin
						WE3_reg = 1'b0;
						ALUControl = 3'b000;
						ALUSrcB = 1'b1;
						RegSrc = 1'b1;
						WE_data = 1'b1;
						MemToReg = 1'b1;  //don't care
						ALUSrcA = 1'b0;
					end
				
				default:
					begin
						WE3_reg = 1'b0;
						ALUControl = 3'b000;
						ALUSrcB = 1'b1;
						RegSrc = 1'b0;
						WE_data = 1'b0;
						MemToReg = 1'b0;
						ALUSrcA = 1'b0;
					end
			endcase
				
			end
	end




endmodule
