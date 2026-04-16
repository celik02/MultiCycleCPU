module instruction_memory #(parameter W = 32)(address, data_out);
	input [W-1:0] address;
	output reg [W-1:0] data_out;

	
	
// I can use 32 addresses for PC but I don't need it. Therefore, in switch-case I am checking for 12 bits. 
	always @ (*)
	begin
		case (address[11:0])
			32'h0:  data_out = 32'b0;
			32'h4:  data_out = 32'b1110_01_011001_0001_0000_000000000000;			   // LDR r0, [r1, 0]	@r0-> 4
			32'h8:  data_out = 32'b1110_01_011001_0011_0001_000000000100;			   // LDR r1, [r3, 4]	@r1->6		
			32'hC:  data_out = 32'b1110_00_001000_0001_0010_00000_00_0_0000;			// ADD r2, r1, r0 	@r2->	10 (expexted) verified
			32'h10: data_out = 32'b1110_01_011000_0000_0010_000000000100;				//	STR r2, [r0,4]		@M[8] -> 10 (expected) verified
			32'h14: data_out = 32'b1110_00_011010_0000_0000_00010_00_0_0000;	   	// LSL r0, r0, 2     @r0-> 16 (expected)    verified
 			32'h18: data_out = 32'b1110_00_011010_0000_0000_00001_01_0_0000;	   	//	LSR r0, r0, 1		@r0-> 8	verified
			32'h1c: data_out = 32'b1110_00_011000_0000_0001_00000_00_0_0001;		   //	ORR r1, r0, r1    @r1-> E(1110)  verified
			32'h20: data_out = 32'b1110_00_000000_0001_0000_00000_00_0_0000;			//	AND r0, r1, r0		@r0->8  verified
			32'h24: data_out = 32'b1110_00_000100_0001_0000_00000_00_0_0000;			// SUB r0, r1, r0		@r0-> 6 verified
			32'h28: data_out = 32'b1110_00_011000_0000_0100_00000_00_0_0001;
			
			
			
			default: data_out = 32'h0; 
		endcase
	end
	
endmodule

// some instructions
/*

	32'b1110_01_011000_0001_0000_000000000100;				// STR r0, [r1, 4]

*/