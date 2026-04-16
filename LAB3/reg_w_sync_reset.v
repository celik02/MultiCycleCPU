module reg_w_sync_reset #(parameter N=8) (clk, rst, in, out);
	input clk, rst;
	input [N-1:0] in;
	output reg [N-1:0] out;
	
	initial out = 0; // initialize reg to 0
	
	always @(posedge clk)
	begin
		if (rst) begin
			out <= 0;
		end else begin
			out <= in;
		end
	end
endmodule



module reg_w_sync_reset_tb();
	reg clk, reset;
	reg [7:0] in, out_gt;
	reg [3:0] vectornum, errors;
	reg [30:0] testvectors[20:0];
	wire [7:0] out;
	
	reg_w_sync_reset dut(.clk(clk), .rst(reset), .in(in), .out(out));
	always
		begin
		clk = 1; #2; clk = 0; #2;
		end
		
	initial
		begin
		$readmemh("reg_w_sync_reset.tv", testvectors); // maybe memh for hex
		vectornum = 0; errors = 0;
		end
		
	always @(posedge clk)
		begin
		#1; {reset, in, out_gt} = testvectors[vectornum];
		end
		
	// check results on falling edge of clk
	always @(negedge clk)
		begin
		
		if (~reset)	// skip during reset pulse
			begin
			if( {out} != {out_gt})
				begin
				$display("Error: out = %h, out_gt = %h", out, out_gt);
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