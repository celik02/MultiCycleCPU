module data_memory(A, WD, WE, CLK, RD);
input [31:0] A, WD;
output [31:0] RD;
input WE, CLK;


// data memory is 256 byte

reg [7:0] data [31:0];


initial
	begin
		$readmemh("ram_init.tv", data);
	end


assign RD = {data[A[7:0] + 3], data[A[7:0]+ 2], data[A[7:0]+ 1], data[A[7:0]]};

always @(posedge CLK)
begin
	if(WE)
		begin
		data[A[7:0]] = WD[7:0];
		data[A[7:0]+ 1] = WD[15:8];
		data[A[7:0]+ 2] = WD[23:16];
		data[A[7:0] + 3] = WD[31:24];
		end
end



endmodule
