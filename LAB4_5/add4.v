module add4#(parameter W=32)(in1,  out);


input [W-1:0] in1;

output [W-1:0] out;

assign out = in1 + 4;


endmodule
