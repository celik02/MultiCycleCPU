module decoder_2x4(A, D);

	input [1:0] A;
	output [3:0] D;

	assign D[3] = A[1] & A[0];
	assign D[2] = A[1] & (~A[0]);
	assign D[1] = (~A[1]) & A[0];
	assign D[0] = (~A[1]) & (~A[0]);

endmodule 


module decoder_2x4_tb();
	
	reg clk;
	reg [1:0] A;
	wire [3:0] D;
	reg [3:0] D_gt;
	reg [3:0] vectornum, errors;
	reg [20:0] testvectors [3:0];
	
	decoder_2x4 dut(.A(A), .D(D));
	 
	always
		begin
		clk = 1; #5; clk = 0; #5;
		end
		
	initial
		begin
		$readmemb("decoder_2x4_vec.tv", testvectors); // maybe memh for hex
		vectornum = 0; errors = 0;
		end
		
	always @(posedge clk)
		begin
		#1; {A,D_gt} = testvectors[vectornum];
		end
		
		
	// check results on falling edge of clk
	always @(negedge clk)
		begin
		
		if( D != D_gt)
			begin
			$display("Error: A = %b, D = %b, D_gt = %b", A, D, D_gt);
			//$display("Outputs = %h (%h expected)", {n,z,v,c,f}, {N,Z,OVF,C_out,F}); // %h for hex
			errors = errors + 1;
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
