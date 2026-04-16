module const_val_generator #(parameter data_W = 8, const_val = 2)(output_data);
	output [data_W-1:0] output_data;
	assign output_data = const_val;
	
	
endmodule
 