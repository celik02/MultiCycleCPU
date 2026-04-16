module extender #(parameter W=32)(in, out);

input [11:0] in;

output [W-1:0] out;


assign out = {20'b0, in[11:0]};


endmodule
