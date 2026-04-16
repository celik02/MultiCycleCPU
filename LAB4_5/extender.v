module extender #(parameter W=8)(in, out, select);

input [W-1:0] in;
input select;

output [W-1:0] out;


assign out = select ? in[7:0] : {3'b0, in[4:0]};


endmodule
