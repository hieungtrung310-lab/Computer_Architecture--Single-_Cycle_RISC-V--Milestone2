module imem(
	input logic i_clk, i_reset,
	input logic [31:0] i_addr,//nối ngõ ra thanh ghi PC ; 2kb = 2^9 x4byte ;ngo vao la dia chi byte chia het cho 4
	output logic [31:0] o_rdata //chua lenh
);
	logic [31:0] imem [2047:0];
	initial begin
	$readmemh("isa_4b.hex", imem, 0, 2047); 
	end
	//
	assign o_rdata = imem[i_addr[12:2]];
endmodule