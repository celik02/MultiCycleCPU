module regFile8 #(parameter W = 8)(A1, A2, A3, WD3, RD1, RD2, WE3, R7, CLK, R0_out);

input [2:0] A1, A2, A3; // A1, A2 addresses for read ports; A3 address for write; WD3 write data; 
input [7:0] WD3, R7;
input WE3, CLK;
output [7:0] RD1, RD2, R0_out;
wire [7:0] RD1_, RD2_; 


// module register_file #(parameter W=8)(clk, in, exout1, exout2, reset, addr1, addr2, addr3, w_en);

wire [31:0] exout01, exout02, exout11, exout12, exout21, exout22, exout31, exout32;


register_file #(W) regF0(.clk(CLK), .in(WD3[W-1:0]), .exout1(exout01[W-1:0]), .exout2(exout02[W-1:0]), .reset('b0), .addr1(A1[1:0]), .addr2(A2[1:0]), .addr3(A3[1:0]), .w_en(~A3[2]&WE3), .R0_out(R0_out));
register_file #(W) regF1(.clk(CLK), .in(WD3[W-1:0]), .exout1(exout11[W-1:0]), .exout2(exout12[W-1:0]), .reset('b0), .addr1(A1[1:0]), .addr2(A2[1:0]), .addr3(A3[1:0]), .w_en(A3[2]&WE3));



mux_2x1 #(W)  mux_out0(.in0(exout01[W-1:0]), .in1(exout11[W-1:0]), .sel(A1[2]), .out(RD1_[W-1:0]));

mux_2x1 #(W)  mux_out1(.in0(exout02[W-1:0]), .in1(exout12[W-1:0]), .sel(A2[2]), .out(RD2_[W-1:0]));



assign RD1 = (A1 == 3'b111) ? R7 : RD1_;
assign RD2 = (A2 == 3'b111) ? R7 : RD2_;


endmodule
