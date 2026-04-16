module mux_4x1 #(parameter N=8) (in0, in1, in2, in3, sel, out);

	input [N-1:0] in0, in1, in2, in3;
	input [1:0] sel;

	output reg [N-1:0] out;

	always @(in0, in1, in2, in3, sel)
		case(sel)
			2'b00: out = in0;
			2'b01: out = in1;
			2'b10: out = in2;
			2'b11: out = in3;
		endcase

endmodule


module mux_4x1_tb();
	reg clk;
	reg [3:0] in0, in1, in2, in3, out_gt;
	reg [1:0] sel;
	wire [3:0] out;
	reg [3:0] vectornum, errors;
	reg [30:0] testvectors [12:0];
	
	
	mux_4x1 #(4) dut(.in0(in0), .in1(in1), .in2(in2), .in3(in3), .out(out), .sel(sel));
	
	always
		begin
		clk = 1; #5; clk = 0; #5;
		end
		
	initial
		begin
			in0 = 'b1010;
			in1 = 'b1011;
			in2 = 'b1100;
			in3 = 'b1101;
			$readmemb("mux_4x1.tv", testvectors); // maybe memh for hex
			vectornum = 0; errors = 0;
		end
		
	always @(posedge clk)
		begin
		#1; {sel,out_gt} = testvectors[vectornum];
		end
		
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
