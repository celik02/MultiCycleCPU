module mux_2x1#(parameter N=8)(in0, in1, sel, out);
  

	input [N-1:0] in0, in1;
	input sel;

	output [N-1:0] out;

	assign out = sel ? in1 : in0;
	
endmodule


module mux_2x1_tb();
	reg clk;
	reg [15:0] in1;
	reg [15:0] in0;
	reg [3:0] sel;
	wire [15:0] out;
	reg [15:0] out_gt;
	reg [3:0] vectornum, errors;
	reg [30:0] testvectors [7:0];
	
	mux_2x1 #(16) dut(.in0(in0), .in1(in1), .sel(sel), .out(out));
	
	always
		begin
		clk = 1; #5; clk = 0; #5;
		end
		
	initial
		begin
			in0 = 'h91F;
			in1 = 'h920;
			$readmemh("mux_2x1.tv", testvectors); // maybe memh for hex
			vectornum = 0; errors = 0;
		end
		
	always @(posedge clk)
		begin
		#1; {sel,out_gt} = testvectors[vectornum];
		end
		
		// check results on falling edge of clk
	always @(negedge clk)
		begin
		
		if( out != out_gt)
			begin
			$display("Error: sel = %b, out = %d, out_gt = %d", sel, out, out_gt);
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
