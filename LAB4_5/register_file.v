module register_file #(parameter W=8)(clk, in, exout1, exout2, reset, addr1, addr2, addr3, w_en, R0_out);

	input clk;
	input reset, w_en;
	output [W-1:0] exout1, exout2, R0_out;
	input [1:0] addr1, addr2, addr3; // addr1 and addr2 are outputs, addr3 is write
	input [W-1:0] in;
	
	wire zero;
	wire [W-1:0] out1, out2, out3, out0;
	wire w_en_0, w_en_1, w_en_2, w_en_3;
	
	assign zero = 0;
	assign R0_out = out0;

	reg_w_rst_en #(W) reg0(.clk(clk), .rst(reset), .en(w_en_0), .in(in), .out(out0));
	reg_w_rst_en #(W) reg1(.clk(clk), .rst(reset), .en(w_en_1), .in(in), .out(out1));
	reg_w_rst_en #(W) reg2(.clk(clk), .rst(reset), .en(w_en_2), .in(in), .out(out2));
	reg_w_rst_en #(W) reg3(.clk(clk), .rst(reset), .en(w_en_3), .in(in), .out(out3));
	
	mux_4x1 #(W) mux1(.in0(out0), .in1(out1), .in2(out2), .in3(out3), .sel(addr1), .out(exout1));
	mux_4x1 #(W) mux2(.in0(out0), .in1(out1), .in2(out2), .in3(out3), .sel(addr2), .out(exout2));
	
	wire [3:0] w_sel;
	decoder_2x4 decoder1(.A(addr3), .D(w_sel));  //addr3 is for writing address
	
	mux_2x1 #(1) muxs0(.in0(zero), .in1(w_sel[0]), .sel(w_en), .out(w_en_0));
	mux_2x1 #(1) muxs1(.in0(zero), .in1(w_sel[1]), .sel(w_en), .out(w_en_1));
	mux_2x1 #(1) muxs2(.in0(zero), .in1(w_sel[2]), .sel(w_en), .out(w_en_2));
	mux_2x1 #(1) muxs3(.in0(zero), .in1(w_sel[3]), .sel(w_en), .out(w_en_3));
                                          
endmodule

module register_file_tb();
	reg clk, reset,w_en;
	reg [7:0] in,exout1_gt, exout2_gt;
	reg [3:0] vectornum, errors;
	reg [40:0] testvectors[20:0];
	wire [7:0] exout1, exout2;
	reg [1:0]  addr1, addr2, addr3;
	
	
	register_file dut(.clk(clk), .in(in), .exout1(exout1), .exout2(exout2), .reset(reset),
							.addr1(addr1), .addr2(addr2), .addr3(addr3), .w_en(w_en));
	always
		begin
		clk = 1; #2; clk = 0; #2;
		end
		
	initial
		begin
		$readmemh("register_file.tv", testvectors); // maybe memh for hex
		vectornum = 0; errors = 0;
		end
		
	always @(posedge clk)
		begin
		#1; {reset,w_en,addr1, addr2, addr3, in, exout1_gt, exout2_gt} = testvectors[vectornum];
		end
	
		
		// check results on falling edge of clk
	always @(negedge clk)
		begin
		
		if( exout1 != exout1_gt || exout2 != exout2_gt)
			begin
			$display("Error: exout1 = %h, exout1_gt = %h, exout2 = %h,  exout2_gt = %h",exout1, exout1_gt, exout2, exout2_gt);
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
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           