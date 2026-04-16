module regFile16 #(parameter W = 32)(A1, A2, A3, WD3, RD1, RD2, WE3, R15, CLK);

input [3:0] A1, A2, A3; // A1, A2 addresses for read ports; A3 address for write; WD3 write data; 
input [31:0] WD3, R15;
input WE3, CLK;
output [31:0] RD1, RD2;
wire [31:0] RD1_, RD2_; 


// module register_file #(parameter W=8)(clk, in, exout1, exout2, reset, addr1, addr2, addr3, w_en);

wire [31:0] exout01, exout02, exout11, exout12, exout21, exout22, exout31, exout32;
wire [3:0] regF_en;

register_file #(W) regF0(.clk(CLK), .in(WD3[31:0]), .exout1(exout01[31:0]), .exout2(exout02[31:0]), .reset('b0), .addr1(A1[1:0]), .addr2(A2[1:0]), .addr3(A3[1:0]), .w_en(regF_en[0]&WE3));
register_file #(W) regF1(.clk(CLK), .in(WD3[31:0]), .exout1(exout11[31:0]), .exout2(exout12[31:0]), .reset('b0), .addr1(A1[1:0]), .addr2(A2[1:0]), .addr3(A3[1:0]), .w_en(regF_en[1]&WE3));
register_file #(W) regF2(.clk(CLK), .in(WD3[31:0]), .exout1(exout21[31:0]), .exout2(exout22[31:0]), .reset('b0), .addr1(A1[1:0]), .addr2(A2[1:0]), .addr3(A3[1:0]), .w_en(regF_en[2]&WE3));
register_file #(W) regF3(.clk(CLK), .in(WD3[31:0]), .exout1(exout31[31:0]), .exout2(exout32[31:0]), .reset('b0), .addr1(A1[1:0]), .addr2(A2[1:0]), .addr3(A3[1:0]), .w_en(regF_en[3]&WE3));


//module mux_4x1 #(parameter N=8) (in0, in1, in2, in3, sel, out);


mux_4x1 #(W)  mux_out0(.in0(exout01[31:0]), .in1(exout11[31:0]), .in2(exout21[31:0]), .in3(exout31[31:0]), .sel(A1[3:2]), .out(RD1_[31:0]));

mux_4x1 #(W)  mux_out1(.in0(exout02[31:0]), .in1(exout12[31:0]), .in2(exout22[31:0]), .in3(exout32[31:0]), .sel(A2[3:2]), .out(RD2_[31:0]));

decoder_2x4 decoder1(.A(A3[3:2]), .D(regF_en));


assign RD1 = (A1 == 4'hF) ? R15 : RD1_;
assign RD2 = (A2 == 4'hF) ? R15 : RD2_;


endmodule
