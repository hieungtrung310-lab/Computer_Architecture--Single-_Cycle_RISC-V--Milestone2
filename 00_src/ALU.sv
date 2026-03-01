module mux2_1(
	input logic  [31:0] a,
	input logic  [31:0] b,
	input logic sel,
	output logic  [31:0] c
	);
	assign c = sel? b:a;
endmodule

module mux16_1(
	input logic [31:0] s0,
	input logic [31:0] s1,
	input logic [31:0] s2,
	input logic [31:0] s3,
	input logic [31:0] s4,
	input logic [31:0] s5,
	input logic [31:0] s6,
	input logic [31:0] s7,
	input logic [31:0] s8,
	input logic [31:0] s9,
	input logic [31:0] s10,
	input logic [31:0] s11,
	input logic [31:0] s12,
	input logic [31:0] s13,
	input logic [31:0] s14,
	input logic [31:0] s15,
	output logic [31:0] y,
	input logic [3:0] sel
);
	//ngo ra tang 1
	logic [31:0] c0;
	logic [31:0] c1;
	logic [31:0] c2;
	logic [31:0] c3;
	logic [31:0] c4;
	logic [31:0] c5;
	logic [31:0] c6;
	logic [31:0] c7;
	//tang 1
	mux2_1 mux1_0 (.a(s0), .b(s1), .sel(sel[0]), .c(c0));
	mux2_1 mux1_1 (.a(s2), .b(s3), .sel(sel[0]), .c(c1));
	mux2_1 mux1_2 (.a(s4), .b(s5), .sel(sel[0]), .c(c2));
	mux2_1 mux1_3 (.a(s6), .b(s7), .sel(sel[0]), .c(c3));
	mux2_1 mux1_4 (.a(s8), .b(s9), .sel(sel[0]), .c(c4));
	mux2_1 mux1_5 (.a(s10), .b(s11), .sel(sel[0]), .c(c5));
	mux2_1 mux1_6 (.a(s12), .b(s13), .sel(sel[0]), .c(c6));
	mux2_1 mux1_7 (.a(s14), .b(s15), .sel(sel[0]), .c(c7));
	
	//ngo ta tang 2
	logic [31:0] d0;
	logic [31:0] d1;
	logic [31:0] d2;
	logic [31:0] d3;
	//tang 2
	mux2_1 muxB_0 (.a(c0), .b(c1), .sel(sel[1]), .c(d0));
	mux2_1 muxB_1 (.a(c2), .b(c3), .sel(sel[1]), .c(d1));
	mux2_1 muxB_2 (.a(c4), .b(c5), .sel(sel[1]), .c(d2));
	mux2_1 muxB_3 (.a(c6), .b(c7), .sel(sel[1]), .c(d3));
	
	//ngo ra tang 3
	logic [31:0] e0;
	logic [31:0] e1;
	//tang 3
	mux2_1 mux3_1 (.a(d0), .b(d1), .sel(sel[2]), .c(e0));
	mux2_1 mux3_2 (.a(d2), .b(d3), .sel(sel[2]), .c(e1));
	//tang 4
	mux2_1 mux4_0 (.a(e0), .b(e1), .sel(sel[3]), .c(y));
endmodule
module sub_mux_32(
    input  logic [31:0] i_op_b,
    input  logic        sub_en,
    output logic [31:0] b_muxed
);
    assign b_muxed[0]  = (~i_op_b[0]  & sub_en) | (i_op_b[0]  & ~sub_en);
    assign b_muxed[1]  = (~i_op_b[1]  & sub_en) | (i_op_b[1]  & ~sub_en);
    assign b_muxed[2]  = (~i_op_b[2]  & sub_en) | (i_op_b[2]  & ~sub_en);
    assign b_muxed[3]  = (~i_op_b[3]  & sub_en) | (i_op_b[3]  & ~sub_en);
    assign b_muxed[4]  = (~i_op_b[4]  & sub_en) | (i_op_b[4]  & ~sub_en);
    assign b_muxed[5]  = (~i_op_b[5]  & sub_en) | (i_op_b[5]  & ~sub_en);
    assign b_muxed[6]  = (~i_op_b[6]  & sub_en) | (i_op_b[6]  & ~sub_en);
    assign b_muxed[7]  = (~i_op_b[7]  & sub_en) | (i_op_b[7]  & ~sub_en);
    assign b_muxed[8]  = (~i_op_b[8]  & sub_en) | (i_op_b[8]  & ~sub_en);
    assign b_muxed[9]  = (~i_op_b[9]  & sub_en) | (i_op_b[9]  & ~sub_en);
    assign b_muxed[10] = (~i_op_b[10] & sub_en) | (i_op_b[10] & ~sub_en);
    assign b_muxed[11] = (~i_op_b[11] & sub_en) | (i_op_b[11] & ~sub_en);
    assign b_muxed[12] = (~i_op_b[12] & sub_en) | (i_op_b[12] & ~sub_en);
    assign b_muxed[13] = (~i_op_b[13] & sub_en) | (i_op_b[13] & ~sub_en);
    assign b_muxed[14] = (~i_op_b[14] & sub_en) | (i_op_b[14] & ~sub_en);
    assign b_muxed[15] = (~i_op_b[15] & sub_en) | (i_op_b[15] & ~sub_en);
    assign b_muxed[16] = (~i_op_b[16] & sub_en) | (i_op_b[16] & ~sub_en);
    assign b_muxed[17] = (~i_op_b[17] & sub_en) | (i_op_b[17] & ~sub_en);
    assign b_muxed[18] = (~i_op_b[18] & sub_en) | (i_op_b[18] & ~sub_en);
    assign b_muxed[19] = (~i_op_b[19] & sub_en) | (i_op_b[19] & ~sub_en);
    assign b_muxed[20] = (~i_op_b[20] & sub_en) | (i_op_b[20] & ~sub_en);
    assign b_muxed[21] = (~i_op_b[21] & sub_en) | (i_op_b[21] & ~sub_en);
    assign b_muxed[22] = (~i_op_b[22] & sub_en) | (i_op_b[22] & ~sub_en);
    assign b_muxed[23] = (~i_op_b[23] & sub_en) | (i_op_b[23] & ~sub_en);
    assign b_muxed[24] = (~i_op_b[24] & sub_en) | (i_op_b[24] & ~sub_en);
    assign b_muxed[25] = (~i_op_b[25] & sub_en) | (i_op_b[25] & ~sub_en);
    assign b_muxed[26] = (~i_op_b[26] & sub_en) | (i_op_b[26] & ~sub_en);
    assign b_muxed[27] = (~i_op_b[27] & sub_en) | (i_op_b[27] & ~sub_en);
    assign b_muxed[28] = (~i_op_b[28] & sub_en) | (i_op_b[28] & ~sub_en);
    assign b_muxed[29] = (~i_op_b[29] & sub_en) | (i_op_b[29] & ~sub_en);
    assign b_muxed[30] = (~i_op_b[30] & sub_en) | (i_op_b[30] & ~sub_en);
    assign b_muxed[31] = (~i_op_b[31] & sub_en) | (i_op_b[31] & ~sub_en);
endmodule

module fa(
		input logic a, b, c_i,
		output logic s, c_o
);
	assign s = a ^ b ^c_i;
	assign c_o = a&b | (a ^ b) & c_i;
endmodule

module alu(
		input logic [31:0] i_op_a,
		input logic [31:0] i_op_b,
		input logic [3:0] i_alu_op,
		output logic [31:0] o_alu_data
);
	
	//thuc hien cong_tru 32bit, sub_en=1 thi thuc hien tru va dung de so sanh luon dung bit c[31](unsigned) hoac S=N^V trong vxl(signed)
	logic [31:0] c;
	logic [31:0] sum;
	logic [31:0] sll, srl, sra;
	logic slt;
	logic sub_en;
	logic [31:0] b_muxed;
alu_ctrl_unit alu_ctrl (
    .i_alu_op(i_alu_op),
    .sum(sum),
    .c(c),
    .sub_en(sub_en),
    .slt(slt)
);
	 sub_mux_32 b_select (.i_op_b(i_op_b), .sub_en(sub_en), .b_muxed(b_muxed));
	fa fa0 (.a(i_op_a[0]),  .b(b_muxed[0]),  .c_i(sub_en), .s(sum[0]),  .c_o(c[0]));
    fa fa1 (.a(i_op_a[1]),  .b(b_muxed[1]),  .c_i(c[0]),   .s(sum[1]),  .c_o(c[1]));
    fa fa2 (.a(i_op_a[2]),  .b(b_muxed[2]),  .c_i(c[1]),   .s(sum[2]),  .c_o(c[2]));
    fa fa3 (.a(i_op_a[3]),  .b(b_muxed[3]),  .c_i(c[2]),   .s(sum[3]),  .c_o(c[3]));
    fa fa4 (.a(i_op_a[4]),  .b(b_muxed[4]),  .c_i(c[3]),   .s(sum[4]),  .c_o(c[4]));
    fa fa5 (.a(i_op_a[5]),  .b(b_muxed[5]),  .c_i(c[4]),   .s(sum[5]),  .c_o(c[5]));
    fa fa6 (.a(i_op_a[6]),  .b(b_muxed[6]),  .c_i(c[5]),   .s(sum[6]),  .c_o(c[6]));
    fa fa7 (.a(i_op_a[7]),  .b(b_muxed[7]),  .c_i(c[6]),   .s(sum[7]),  .c_o(c[7]));
    fa fa8 (.a(i_op_a[8]),  .b(b_muxed[8]),  .c_i(c[7]),   .s(sum[8]),  .c_o(c[8]));
    fa fa9 (.a(i_op_a[9]),  .b(b_muxed[9]),  .c_i(c[8]),   .s(sum[9]),  .c_o(c[9]));
    fa fa10(.a(i_op_a[10]), .b(b_muxed[10]), .c_i(c[9]),   .s(sum[10]), .c_o(c[10]));
    fa fa11(.a(i_op_a[11]), .b(b_muxed[11]), .c_i(c[10]),  .s(sum[11]), .c_o(c[11]));
    fa fa12(.a(i_op_a[12]), .b(b_muxed[12]), .c_i(c[11]),  .s(sum[12]), .c_o(c[12]));
    fa fa13(.a(i_op_a[13]), .b(b_muxed[13]), .c_i(c[12]),  .s(sum[13]), .c_o(c[13]));
    fa fa14(.a(i_op_a[14]), .b(b_muxed[14]), .c_i(c[13]),  .s(sum[14]), .c_o(c[14]));
    fa fa15(.a(i_op_a[15]), .b(b_muxed[15]), .c_i(c[14]),  .s(sum[15]), .c_o(c[15]));
    fa fa16(.a(i_op_a[16]), .b(b_muxed[16]), .c_i(c[15]),  .s(sum[16]), .c_o(c[16]));
    fa fa17(.a(i_op_a[17]), .b(b_muxed[17]), .c_i(c[16]),  .s(sum[17]), .c_o(c[17]));
    fa fa18(.a(i_op_a[18]), .b(b_muxed[18]), .c_i(c[17]),  .s(sum[18]), .c_o(c[18]));
    fa fa19(.a(i_op_a[19]), .b(b_muxed[19]), .c_i(c[18]),  .s(sum[19]), .c_o(c[19]));
    fa fa20(.a(i_op_a[20]), .b(b_muxed[20]), .c_i(c[19]),  .s(sum[20]), .c_o(c[20]));
    fa fa21(.a(i_op_a[21]), .b(b_muxed[21]), .c_i(c[20]),  .s(sum[21]), .c_o(c[21]));
    fa fa22(.a(i_op_a[22]), .b(b_muxed[22]), .c_i(c[21]),  .s(sum[22]), .c_o(c[22]));
    fa fa23(.a(i_op_a[23]), .b(b_muxed[23]), .c_i(c[22]),  .s(sum[23]), .c_o(c[23]));
    fa fa24(.a(i_op_a[24]), .b(b_muxed[24]), .c_i(c[23]),  .s(sum[24]), .c_o(c[24]));
    fa fa25(.a(i_op_a[25]), .b(b_muxed[25]), .c_i(c[24]),  .s(sum[25]), .c_o(c[25]));
    fa fa26(.a(i_op_a[26]), .b(b_muxed[26]), .c_i(c[25]),  .s(sum[26]), .c_o(c[26]));
    fa fa27(.a(i_op_a[27]), .b(b_muxed[27]), .c_i(c[26]),  .s(sum[27]), .c_o(c[27]));
    fa fa28(.a(i_op_a[28]), .b(b_muxed[28]), .c_i(c[27]),  .s(sum[28]), .c_o(c[28]));
    fa fa29(.a(i_op_a[29]), .b(b_muxed[29]), .c_i(c[28]),  .s(sum[29]), .c_o(c[29]));
    fa fa30(.a(i_op_a[30]), .b(b_muxed[30]), .c_i(c[29]),  .s(sum[30]), .c_o(c[30]));
    fa fa31(.a(i_op_a[31]), .b(b_muxed[31]), .c_i(c[30]),  .s(sum[31]), .c_o(c[31]));

	 sll_32 sll_block (.i_op_a(i_op_a), .i_op_b(i_op_b[4:0]), .sll(sll));
    srl32  srl_block (.i_op_a(i_op_a), .i_op_b(i_op_b[4:0]), .srl(srl));
    sra32  sra_block (.i_op_a(i_op_a), .i_op_b(i_op_b[4:0]), .sra(sra));
	
alu_mux_unit alu_mux (
    .i_op_a(i_op_a),
    .i_op_b(i_op_b),
    .sum(sum),
    .c(c),
    .sll(sll),
    .srl(srl),
    .sra(sra),
    .i_alu_op(i_alu_op),
    .o_alu_data(o_alu_data)
);
	endmodule	
	
	
	//dich trai logic
module sll_32(
    input  logic [31:0] i_op_a,    // dữ liệu cần dịch
    input  logic [31:0] i_op_b,    // thanh ghi chứa giá trị dịch
    output logic [31:0] sll        // kết quả sau dịch
);
    // khai báo biến trung gian
    logic [4:0] dich;
    logic [31:0] s0;
    logic [31:0] s1;
    logic [31:0] s2;
    logic [31:0] s3;
    logic [31:0] s4;

    // gán số bit cần dịch
    assign dich = i_op_b[4:0];

    // mạch dịch trái logic 32 bit
    always_comb begin
        // tầng 1
        s0 = dich[0] ? {i_op_a[30:0], 1'b0} : i_op_a;
        // tầng 2
        s1 = dich[1] ? {s0[29:0], 2'b0} : s0;
        // tầng 3
        s2 = dich[2] ? {s1[27:0], 4'b0} : s1;
        // tầng 4
        s3 = dich[3] ? {s2[23:0], 8'b0} : s2;
        // tầng 5
        s4 = dich[4] ? {s3[15:0], 16'b0} : s3;
    end

    // xuất kết quả cuối cùng
    assign sll = s4;
endmodule


		//dich phai logic
module srl32 (
    input  logic [31:0] i_op_a,
    input  logic [4:0]  i_op_b,
    output logic [31:0] srl
);
    //dịch phải logic
    logic [4:0]  dich;
    logic [31:0] s5;
    logic [31:0] s6;
    logic [31:0] s7;
    logic [31:0] s8;
    logic [31:0] s9;

    assign dich = i_op_b;

    always_comb begin
        //tầng 1
        s5 = dich[0] ? {1'b0, i_op_a[31:1]} : i_op_a;
        //tầng 2
        s6 = dich[1] ? {2'b0, s5[31:2]} : s5;
        //tầng 3
        s7 = dich[2] ? {4'b0, s6[31:4]} : s6;
        //tầng 4
        s8 = dich[3] ? {8'b0, s7[31:8]} : s7;
        //tầng 5
        s9 = dich[4] ? {16'b0, s8[31:16]} : s8;
    end

    assign srl = s9;
endmodule

		//dich phai so hoc
module sra32 (
    input  logic [31:0] i_op_a,
    input  logic [4:0]  i_op_b,
    output logic [31:0] sra
);
    //dịch phải số học
    logic [4:0]  dich;
    logic [31:0] s10;
    logic [31:0] s11;
    logic [31:0] s12;
    logic [31:0] s13;
    logic [31:0] s14;

    assign dich = i_op_b;

    always_comb begin
        //tầng 1
        s10 = dich[0] ? {i_op_a[31], i_op_a[31:1]} : i_op_a;
        //tầng 2
        s11 = dich[1] ? {{2{i_op_a[31]}}, s10[31:2]} : s10;
        //tầng 3
        s12 = dich[2] ? {{4{i_op_a[31]}}, s11[31:4]} : s11;
        //tầng 4
        s13 = dich[3] ? {{8{i_op_a[31]}}, s12[31:8]} : s12;
        //tầng 5
        s14 = dich[4] ? {{16{i_op_a[31]}}, s13[31:16]} : s13;
    end

    assign sra = s14;
endmodule
module alu_ctrl_unit (
    input  logic [3:0]  i_alu_op,
    input  logic [31:0] sum,
    input  logic [31:0] c,
    output logic         sub_en,
    output logic         slt
);

    //=========================
    // sub_en logic
    //=========================
    logic cond0, cond1;
    assign cond0  = (~i_alu_op[3] & ~i_alu_op[2] &  i_alu_op[1]);
    assign cond1  = (~i_alu_op[3] & ~i_alu_op[2] & ~i_alu_op[1] & i_alu_op[0]);
    assign sub_en = cond0 | cond1;

    //=========================
    // slt logic
    //=========================
    logic term0, term1, term2, term3;
    assign term0 = ~sum[31] & ~c[30] &  c[31];
    assign term1 = ~sum[31] &  c[30] & ~c[31];
    assign term2 =  sum[31] & ~c[30] & ~c[31];
    assign term3 =  sum[31] &  c[30] &  c[31];
    assign slt   = term0 | term1 | term2 | term3;

endmodule
module alu_mux_unit (
    input  logic [31:0] i_op_a,
    input  logic [31:0] i_op_b,
    input  logic [31:0] sum,
    input  logic [31:0] c,
    input  logic [31:0] sll,
    input  logic [31:0] srl,
    input  logic [31:0] sra,
    input  logic [3:0]  i_alu_op,
    output logic [31:0] o_alu_data
);

    //=======================================================
    //  Các dây trung gian cho từng phần logic SLT
    //=======================================================
    logic term0, term1, term2, term3;
    logic slt;

    // Nối dây từng điều kiện nhỏ (không gộp lại)
    assign term0 = ~sum[31] & ~c[30] &  c[31];
    assign term1 = ~sum[31] &  c[30] & ~c[31];
    assign term2 =  sum[31] & ~c[30] & ~c[31];
    assign term3 =  sum[31] &  c[30] &  c[31];

    assign slt = term0 | term1 | term2 | term3;

    //=======================================================
    //  Các dây trung gian cho ngõ mux16_1
    //=======================================================
    logic [31:0] s0_data, s1_data, s2_data, s3_data;
    logic [31:0] s4_data, s5_data, s6_data;
    logic [31:0] s7_data, s8_data, s9_data;
    logic [31:0] s10_data;
    logic [31:0] s11_data, s12_data, s13_data, s14_data, s15_data;

    assign s0_data  = sum;
    assign s1_data  = sum;
    assign s2_data  = {31'b0, slt};
    assign s3_data  = {31'b0, ~c[31]};
    assign s4_data  = (~i_op_a & i_op_b) | (i_op_a & ~i_op_b); // XOR
    assign s5_data  = i_op_a | i_op_b;
    assign s6_data  = i_op_a & i_op_b;
    assign s7_data  = sll;
    assign s8_data  = srl;
    assign s9_data  = sra;
    assign s10_data = i_op_b;
    assign s11_data = 32'b0;
    assign s12_data = 32'b0;
    assign s13_data = 32'b0;
    assign s14_data = 32'b0;
    assign s15_data = 32'b0;

    //=======================================================
    //  Instance of mux16_1
    //=======================================================
    mux16_1 mux_result (
        .s0(s0_data),
        .s1(s1_data),
        .s2(s2_data),
        .s3(s3_data),
        .s4(s4_data),
        .s5(s5_data),
        .s6(s6_data),
        .s7(s7_data),
        .s8(s8_data),
        .s9(s9_data),
        .s10(s10_data),
        .s11(s11_data),
        .s12(s12_data),
        .s13(s13_data),
        .s14(s14_data),
        .s15(s15_data),
        .y(o_alu_data),
        .sel(i_alu_op)
    );

endmodule


		//chon du lieu xuat

	//always_comb begin
		//case(i_alu_op)
			//4'b0000: o_alu_data = sum; //cong +
			//4'b0001: o_alu_data = sum; //tru -
			//4'b0010: o_alu_data = {31'b0, slt}; //nho hon co dau slt
			//4'b0011: o_alu_data = {31'b0, ~c[31]}; //nho hon khong dau sltu
			//4'b0100: o_alu_data = (~i_op_a & i_op_b) | (i_op_a & ~i_op_b); //xor
			//4'b0101: o_alu_data = i_op_a | i_op_b; //or
			//4'b0110: o_alu_data = i_op_a & i_op_b; //and
			//4'b0111: o_alu_data = sll; //sll
			//4'b1000: o_alu_data = srl; //srl
			//4'b1001: o_alu_data = sra; //sra
			//4'b1010: o_alu_data = i_op_b;
			//default: o_alu_data = 32'b0;
		//endcase
	//end
			

	