module shifter(in, SH, sham5, out);

input [31:0] in;
input [1:0] SH;
input [4:0] sham5;
output [31:0] out;

assign out = SH[0] ? in >> sham5 : in << sham5;

endmodule

