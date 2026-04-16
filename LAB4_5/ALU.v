/// 8-Bit ALU ///
/////////////////

module ALU #(parameter W=8) (A, B, I,  F, C_out, OVF, Z, N);

	input signed [W-1:0] A;
	input signed [W-1:0] B;
	input [2:0] I;
	reg [W-1:0] temp;

	output reg C_out, OVF, Z, N;
	output reg signed [W-1:0] F;


always @(A, B, I)
	begin
	case(I)
		3'b000:	begin // addition sets all flag
					{C_out, F} = A + B;
					if (A[W-1] ~^ B[W-1])
						OVF = F[W-1] ^ A[W-1];
					else
						OVF = 0;
						
					end
		3'b001:	begin // substraction sets all flag
					{C_out, F} = A - B;
					if ((A[W-1] ^ B[W-1]))
						OVF = F[W-1] ^ A[W-1];
					else
						OVF = 0;
						
					end
		3'b010:	begin // and 
					F = A & B;
					
					if( F==0)
						Z=1;
					else
						Z=0;
					C_out = 0;
					OVF = 0;
					end
		3'b011:	begin // or 
					F = A | B;
					C_out = 0;
					OVF = 0;
					end
		3'b100:	begin // xor  
					F = A ^ B;
					C_out = 0;
					OVF = 0;
					end
		3'b101:	begin // clear 
					F = 0;
					C_out = 0;
					OVF = 0;
					end
		3'b110:	begin // MOV
				
					C_out = 0;
					OVF = 0;
					
					case(B[4:3])
						2'b00: begin
								 F = (A << B[2:0]) | (A >>  W - B[2:0]); // rotate left
								 end
						2'b01: begin
								 F = (A >> B[2:0]) | (A <<  W - B[2:0]); // rotate right
						
								 end
								 
						2'b10: begin
									F = A << B[2:0]; // logical shift left
								 end
								 
						2'b11: begin
									F = A >>> B[2:0]; // arithmetic shift right
								 end
					endcase
					end
					
		3'b111:	begin // logical shift right
					F = A >> B[2:0];
					C_out = 0;
					OVF = 0;
					end
			
	endcase			
	N = F[W-1];
	Z = (F == 0);
	end
endmodule
