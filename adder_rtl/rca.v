module full_adder ( 
	input i_bit1, i_bit2,i_carry,
	output o_sum, o_carry
	);

	wire w_Wire_1; // A XOR B
	wire w_Wire_2; // (A XOR B) AND Carry-in
	wire w_Wire_3; // A AND B

	assign w_Wire_1 = i_bit1 ^ i_bit2;
	assign w_Wire_2 = w_Wire_1 & i_carry;
	assign w_Wire_3 = i_bit1 & i_bit2;

	assign o_sum = w_Wire_1 ^ i_carry;
	assign o_carry = w_Wire_2 | w_Wire_3;

endmodule  

	//now RCA wrapper

module ripple_carry_adder #(parameter WIDTH)
	( input [WIDTH-1:0] i_add_term1, 
	  input [WIDTH-1:0] i_add_term2,
	  output [WIDTH : 0] o_result
	);


	wire [WIDTH:0] w_CARRY;
	wire [WIDTH-1:0] w_SUM;
	//no carry_in on the first adder
 	assign w_CARRY[0] = 1'b0;
	
		genvar ii;
		

		generate
			for( ii = 0 , ii < WIDTH; ii = ii + 1) begin
			//instantiate your full_adder module
			full_adder full_adder_inst( 
			.i_bit1(i_add_term1[ii]),
			.i_bit2(i_add_term2[ii]),
			.i_carry(w_CARRY[ii]),
			.o_sum(w_SUM[ii]),
			.o_carry(w_CARRY[ii+1])
			);
	end
endgenerate

		assign o_result = {w_CARRY[WIDTH], w_SUM}; //

endmodule
	