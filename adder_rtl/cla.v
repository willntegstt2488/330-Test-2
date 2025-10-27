

// create default: 4-Bit CLA

module four_bit_cla(
	input [ 3:0 ] a,
	input [ 3:0 ] b,
	input cin,
	output [ 3:0 ] sum,
	output cout);

	wire [ 3:0 ] g, p;
	wire [ 4:0 ] c;


	assign g = a & b;
	assign p = a ^ b;

	//Carry Lookahead
	assign c[0] = cin;
	assign c[1] = g[0] | (p[0] & c[0]);
	assign c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c[0]);
	assign c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c[0]);
	assign c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & 			c[0]);

	// Output logic
	assign sum = p ^ c[3:0];
	assign cout = c[4];
endmodule

module cla #(parameter WIDTH = 8) 
	(input [ WIDTH-1:0 ] i_bit1,
	 input [ WIDTH-1:0 ] i_bit2,
	 input C_in,
	 output [ WIDTH-1:0] o_SUM,
	 output C_out);
	

	// CLA Carry Block param
	localparam NUM_BLOCK = WIDTH/4;
	wire [NUM_BLOCK:0] carry;
	
	assign carry[0] = C_in;


		//Generate block 

		genvar ii;
		generate 
			for( ii = 0; ii < NUM_BLOCK; ii = ii + 1) begin : CLA_BLOCKS
				
				four_bit_cla block(
					.a(i_bit1[ii*4 +: 4]), // automatically selects the right 4 bits for each block
					.b(i_bit2[ii*4 +: 4]),
					.cin(carry[ii]),
					.sum(o_SUM[ii*4 +: 4]),
					.cout(carry[ii+1])
				);
			end
		endgenerate

		//Output logic
	
		assign C_out = carry[NUM_BLOCK];
endmodule
