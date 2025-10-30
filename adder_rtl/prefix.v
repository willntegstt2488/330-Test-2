//parameterized parallel prefix adder- KS

module prefix_adder #(parameter WIDTH = 8)

	(input [WIDTH-1:0] a,
	 input [WIDTH-1:0] b,
	 input cin,
	 output [WIDTH-1:0] sum,
	 output cout
	);


	// number of levels needed
	localparam LEVELS = $clog2(WIDTH); // calculate log base 2 of bit-width

	// initial generate and propagate
	wire [WIDTH-1:0] g,p;
	assign g = a & b;
	assign p = a ^ b;
	
	// prefix tree levels 
	// formatted G[level][bit] and P[level][bit]

	wire [WIDTH-1:0] G [0:LEVELS];
	wire [WIDTH-1:0] P [0:LEVELS];

	//reset values
	assign G[0] = g;
	assign P[0] = p;

	//generate prefix tree levels
	genvar lvl,i;
	generate
	//for each level
		for (lvl = 1; lvl <= LEVELS; lvl = lvl + 1) begin: prefix_levels
			//bit span at this level
			localparam SPAN = 1 << (lvl-1);
			

			//for each bit position
			for (i = 0; i < WIDTH; i = i + 1) begin: bit_positions
				if(i < SPAN) begin
				// if not enough bits to the right, level up
				assign G[lvl][i] = G[lvl-1][i];
				assign P[lvl][i] = P[lvl-1][i];
			end else begin
	//combine with the value SPAN positions back  (Gi:j) = (Gi:k) tensor product (Gk-1:j)
				
				assign G[lvl][i] = G[lvl-1][i] | (P[lvl-1][i] & G[lvl-1][i-SPAN]);
				assign P[lvl][i] = P[lvl-1][i] & P[lvl-1][i-SPAN];
				end
			end	
		end
	endgenerate
	

	// Computation of carries from final Generate values
	wire [WIDTH:0] carry;
	assign carry[0] = cin;
	
	genvar c;
	generate
		for (c = 0; c < WIDTH; c = c + 1) begin: carry_computation
			
			assign carry[c+1] = G[LEVELS][c] | (P[LEVELS][c] & cin);
		end
	endgenerate
	
	assign sum = p ^ carry[WIDTH-1:0];
	assign cout = carry[WIDTH];
endmodule
	

