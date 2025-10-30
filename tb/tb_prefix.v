`timescale 1ns/1ps
// tb for PREFIX ADDER

module tb_prefix ();

parameter WIDTH = 8;

	reg  [WIDTH-1:0]i_add_term1;
	reg [WIDTH-1:0]i_add_term2;
	wire [WIDTH-1:0] prefix_sum;
	wire prefix_cout;
	wire [WIDTH:0] o_result;
	
	//results for checking
	reg [WIDTH:0] expected;
	integer num_tests;
	integer num_passed;
	
	//Instantiate the prefix 
	 prefix_adder #(.WIDTH(WIDTH)) dut(
		.a(i_add_term1),
		.b(i_add_term2),
		.cin(1'b0),
		.sum(prefix_sum),
		.cout(prefix_out)
	);

assign o_result = {prefix_out, prefix_sum};

		
	// Test stim
	
	initial begin
		
		//default
		i_add_term1 = 0;
		i_add_term2 = 0;
		num_tests =0;
		num_passed =0;
	
		$display ("=========================================");
		$display ("Testing %0d-bit Kogge-Stone Prefix Adder", WIDTH);
		$display ("=========================================");
	
		#10 // wait period for initialization 
		
		// test case 1: 0+0 =0

		i_add_term1 =0;
		i_add_term2 =0;
		expected = 0;
		#10;
		check_result("0 + 0");

               // test case 2: 1+1 =2

		i_add_term1 =1;
		i_add_term2 =1;
		expected = 2;
		#10;
		check_result("1 + 1");

		// test case 3: simple addition

		i_add_term1 = 10;
		i_add_term2 = 15;
		expected = 25;
		#10;
		check_result("10 + 15");

		//test case 4: Maximum Value (no overflow)

		i_add_term1 = (1 << WIDTH) -1 ; // max value
		i_add_term2 = 0;
		expected = (1 << WIDTH) -1;
		#10;
		check_result("MAX + 0");
		
		//test case 5: Overflow Test

		i_add_term1 = (1 << WIDTH) -1; 
		i_add_term2 = 1;
		expected = (1 << WIDTH);
		check_result("MAX + 1 (overflow)");
	
		//test case 6: Middle Values

		i_add_term1 = (1 << (WIDTH-1)); // half of max value
		i_add_term2 = (1 << (WIDTH-1));	
		expected = (1 << WIDTH);  
		#10;
		check_result("half + half");  //should set carry-out = 1
		

		//test case 7: Random Test 1
		
		i_add_term1 = 123;
		i_add_term2 = 45;
		expected = 168;
		#10;
		check_result("123 + 45");

		//test case 8: Random test 2

		i_add_term1 = (1 << (WIDTH-2)); //quarter of max range
		i_add_term2 = (1 << (WIDTH-3)); //eighth of max range
		expected = i_add_term1 + i_add_term2;
		#10;
		check_result("Large value test");

		//outcome summary
		#10;
		$display ("=========================================");
		$display (" Test Summary: %0d/%0d tests passed", num_passed, num_tests);
		$display ("=========================================");

		if (num_passed == num_tests)
			$display("ALL TESTS PASSED!");
		else 
			$display("SOME TEST FAILED!");
		$finish;
	end

	
	//Task to check results
	task check_result;
		input [80*8-1:0] test_name;
		begin
			num_tests = num_tests +1;
			if(o_result === expected) begin
				$display("PASS: %0s | %0d + %0d = %0d )", test_name,i_add_term1,i_add_term2,o_result);
				num_passed = num_passed + 1;
			end else begin
				$display("FAIL: %0s| %0d + %0d = %0d (expected %0d)", test_name, i_add_term1, i_add_term2, o_result, expected);
			end
		end
	endtask

	initial begin
		$dumpfile("tb_prefix.vcd");
		$dumpvars(0, tb_prefix);
	end
endmodule	
	