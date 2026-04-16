module const_val_generator #(parameter data_W = 4, const_val = 5) (clk);
	input clk;
	reg [data_W-1:0] databus_reg;
	wire [data_W-1:0] data_wire;
	
	assign data_wire = databus_reg;
	
	always @(posedge clk)
	begin
		databus_reg = const_val;
	end
	
	
endmodule
 