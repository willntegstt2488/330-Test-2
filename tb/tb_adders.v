`timescale 1ns/1ps


 // NOT WORKING 



module tb_adders();

    // DUT input/output signals
    reg [63:0] a, b;

    // 8-bit
    wire [7:0]  sum8_rca, sum8_cla, sum8_prefix;
    wire cout8_cla, cout8_prefix;

    // 16-bit
    wire [15:0] sum16_rca, sum16_cla, sum16_prefix;
    wire cout16_cla, cout16_prefix;

    // 32-bit
    wire [31:0] sum32_rca, sum32_cla, sum32_prefix;
    wire cout32_cla, cout32_prefix;

    // 64-bit
    wire [63:0] sum64_rca, sum64_prefix;
    wire cout64_cla, cout64_prefix;

    // ======================================================
    // Instantiate all adders once per width
    // ======================================================
    // 8-bit
    ripple_carry_adder #(.WIDTH(8)) rca8 (.i_add_term1(a[7:0]), .i_add_term2(b[7:0]), .o_result(sum8_rca));
    cla                 #(.WIDTH(8)) cla8 (.i_bit1(a[7:0]), .i_bit2(b[7:0]), .C_in(1'b0), .o_SUM(sum8_cla), .C_out(cout8_cla));
    prefix_adder        #(.WIDTH(8)) pre8 (.a(a[7:0]), .b(b[7:0]), .cin(1'b0), .sum(sum8_prefix), .cout(cout8_prefix));

    // 16-bit
    ripple_carry_adder #(.WIDTH(16)) rca16 (.i_add_term1(a[15:0]), .i_add_term2(b[15:0]), .o_result(sum16_rca));
    cla                 #(.WIDTH(16)) cla16 (.i_bit1(a[15:0]), .i_bit2(b[15:0]), .C_in(1'b0), .o_SUM(sum16_cla), .C_out(cout16_cla));
    prefix_adder        #(.WIDTH(16)) pre16 (.a(a[15:0]), .b(b[15:0]), .cin(1'b0), .sum(sum16_prefix), .cout(cout16_prefix));

    // 32-bit
    ripple_carry_adder #(.WIDTH(32)) rca32 (.i_add_term1(a[31:0]), .i_add_term2(b[31:0]), .o_result(sum32_rca));
    cla                 #(.WIDTH(32)) cla32 (.i_bit1(a[31:0]), .i_bit2(b[31:0]), .C_in(1'b0), .o_SUM(sum32_cla), .C_out(cout32_cla));
    prefix_adder        #(.WIDTH(32)) pre32 (.a(a[31:0]), .b(b[31:0]), .cin(1'b0), .sum(sum32_prefix), .cout(cout32_prefix));

    // 64-bit
    ripple_carry_adder #(.WIDTH(64)) rca64 (.i_add_term1(a[63:0]), .i_add_term2(b[63:0]), .o_result(sum64_rca));
    cla                 #(.WIDTH(64)) cla64 (.i_bit1(a[63:0]), .i_bit2(b[63:0]), .C_in(1'b0), .o_SUM(sum64_cla), .C_out(cout64_cla));
    prefix_adder        #(.WIDTH(64)) pre64 (.a(a[63:0]), .b(b[63:0]), .cin(1'b0), .sum(sum64_prefix), .cout(cout64_prefix));

    // ======================================================
    // Testbench sequence
    // ======================================================
    initial begin
        // 8-bit tests
        $display("\n--- Testing 8-bit Adders ---");
        a=0; b=0; #10;
        a=1; b=1; #10;
        a=15; b=10; #10;
        a=64'hFF; b=0; #10;
        a=64'hFF; b=1; #10;

        // 16-bit tests
        $display("\n--- Testing 16-bit Adders ---");
        a=0; b=0; #10;
        a=1; b=1; #10;
        a=15; b=10; #10;
        a=64'hFFFF; b=0; #10;
        a=64'hFFFF; b=1; #10;

        // 32-bit tests
        $display("\n--- Testing 32-bit Adders ---");
        a=0; b=0; #10;
        a=1; b=1; #10;
        a=15; b=10; #10;
        a=64'hFFFFFFFF; b=0; #10;
        a=64'hFFFFFFFF; b=1; #10;

        // 64-bit tests
        $display("\n--- Testing 64-bit Adders ---");
        a=0; b=0; #10;
        a=1; b=1; #10;
        a=15; b=10; #10;
        a=64'hFFFFFFFFFFFFFFFF; b=0; #10;
        a=64'hFFFFFFFFFFFFFFFF; b=1; #10;

        $display("\nAll width tests complete.\n");
        $finish;
    end

endmodule

	