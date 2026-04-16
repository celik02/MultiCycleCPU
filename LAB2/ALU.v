/// 8-Bit ALU ///
/////////////////

module ALU #(parameter W=8) (A, B, I, F, C_out, OVF, Z, N);

	input [W-1:0] A;
	input [W-1:0] B;
	input [2:0] I;
	reg [W-1:0] temp;

	output reg C_out, OVF, Z, N;
	output reg signed [W-1:0] F;


always @(A, B, I)
	begin
	case(I)
		3'b000:	begin  // A+B
					{C_out, F} = A + B;
					if (A[W-1] ~^ B[W-1])
						OVF = F[W-1] ^ A[W-1];
					else
						OVF = 0;
					end
		3'b001:	begin // A-B
					{C_out, F} = A - B;
					if ((A[W-1] ^ B[W-1]))
						OVF = F[W-1] ^ A[W-1];
					else
						OVF = 0;
					end
		3'b010:	begin //B-A
					{C_out,F} = B-A;
					if ((A[W-1] ^ B[W-1]))
						OVF = F[W-1] ^ B[W-1];
					else
						OVF = 0;
					end
		3'b111:	begin // bit clear   // for LAB2 control signal is changed to 111 from 011
					F = A & (~B);
					C_out = 0;
					OVF = 0;
					end
		3'b100:	begin //AND
					F = A & B;
					C_out = 0;
					OVF = 0;
					end
		3'b101:	begin //OR
					F = A | B;
					C_out = 0;
					OVF = 0;
					end
		3'b110:	begin //XOR
					F = A ^ B;
					C_out = 0;
					OVF = 0;
					end
		3'b011:	begin //EXNOR   // for lab 2 control signal changed to 011 from 111
					F = A ~^ B;
					C_out = 0;
					OVF = 0;
					end
	endcase			
	N = F[W-1];
	Z = (F == 0);
	end
endmodule

//module ALU_tb();
//	reg clk;
//	reg [7:0] A, B,out_gt;
//	wire [7:0] out;
//	reg [3:0] vectornum, errors;
//	reg [30:0] testvectors [12:0];
//endmodule

module test_bench ();

	reg clk, reset;
	reg signed [7:0] A, B;
	reg [2:0] I;
	reg signed[7:0] F;
	reg C_out, OVF, Z, N;
	
	wire signed [7:0] f;
	wire c, v, z, n;

	reg [3:0] vectornum, errors;
	reg [30:0] testvectors[20:0];
	
	ALU dut(.A(A), .B(B), .I(I), .F(f), .C_out(c), .OVF(v), .Z(z), .N(n));
	
	// clock generation
	always
		begin
		clk = 1; #5; clk = 0; #5;
		end
		
	// initial block for the beginning of the test
	initial
		begin
		$readmemh("alu_test.tv", testvectors); // maybe memh for hex
		vectornum = 0; errors = 0;
		reset = 1; #30; reset = 0;
		end
	
	// apply test vectors on rising edge of clk
	always @(posedge clk)
		begin
		#1; {I, A, B, N, Z, OVF, C_out, F} = testvectors[vectornum];
		end
		
	// check results on falling edge of clk
	always @(negedge clk)
		begin
		
		if (~reset)	// skip during reset pulse
			begin
			if( {n,z,v,c,f} != {N,Z,OVF,C_out,F})
				begin
				$display("Error: A = %d, B = %d, I = %d", A, B, I);
				$display("Outputs = %h (%h expected)", {n,z,v,c,f}, {N,Z,OVF,C_out,F}); // %h for hex
				errors = errors + 1;
				end
			end
			
		// increment array index and read next test vector
		vectornum = vectornum + 1;
		if (testvectors[vectornum] === 4'bx)
			begin
			$display("%d test completed with %d errors", vectornum, errors);
			$stop;
			end
		
		end


endmodule