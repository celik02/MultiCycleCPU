module reg_w_shft #(parameter N=8) (clk, rst, par_ser, shftr_l, p_in, p_out, s_in_l, s_in_r, s_out_l, s_out_r);

	input clk, rst, par_ser, shftr_l, s_in_l, s_in_r;
	input [N-1:0] p_in;
	
	output s_out_l, s_out_r;
	output reg [N-1:0] p_out;
	assign s_out_l = p_out[N-1];
	assign s_out_r = p_out[0];
	
	always @(posedge clk)
	begin
		if (rst)
			p_out <= 0;
		else
			if (par_ser)
				p_out <= p_in;
			else
				if (shftr_l)
					p_out <= {s_in_l, p_out[N-1:1]};
				else
					p_out <= {p_out[N-2:0], s_in_r};
		
	end

endmodule


module reg_w_shft_tb();

	reg clk, reset, par_ser, shftr_l, s_in_l, s_in_r;
	reg [7:0] p_in, p_out_gt;
	reg [3:0] vectornum, errors;
	reg [30:0] testvectors[20:0];
	wire [7:0] p_out;
	wire s_out_l, s_out_r;
	reg_w_shft dut(.clk(clk), .rst(reset), .par_ser(par_ser), .shftr_l(shftr_l), .p_in(p_in), .p_out(p_out), .s_in_l(s_in_l), 
							.s_in_r(s_in_r), .s_out_l(s_out_l), .s_out_r(s_out_r));
							
	always
		begin
		clk = 1; #2; clk = 0; #2;
		end
		
	initial
		begin
		$readmemh("reg_w_shft.tv", testvectors); // maybe memh for hex
		vectornum = 0; errors = 0;
		end
		
	always @(posedge clk)
		begin
		#1; {reset, par_ser, shftr_l, s_in_l, s_in_r, p_in, p_out_gt} = testvectors[vectornum];
		end
		
	// check results on falling edge of clk
	always @(negedge clk)
		begin
		
		if (~reset)	// skip during reset pulse
			begin
			if( {p_out} != {p_out_gt})
				begin
				$display("Error: out = %h, out_gt = %h", p_out, p_out_gt);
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
