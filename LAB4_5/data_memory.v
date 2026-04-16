module data_memory(A, WD, WE, CLK, RD);
input [7:0] A, WD;
output [15:0] RD;
input WE, CLK;


// data memory contains 

reg [7:0] data[127:0];


initial
	begin
		$readmemh("ram_init_subroutine3.tv", data);
	end


assign RD = {data[A[7:0]+ 1], data[A[7:0]]};

always @(posedge CLK)
begin
	if(WE)
		begin
		data[A[7:0]] = WD[7:0];
		end
end



endmodule
