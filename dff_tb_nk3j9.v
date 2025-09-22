// Verilog Testbench for D Flip-Flop
`timescale 1ns / 1ps

module dff_tb;

    // Inputs
    reg clk;
    reg d;
    reg rst;
    reg set;

    // Outputs
    wire q;

    // Instantiate the Unit Under Test (UUT)
    d_flip_flop uut (
        .clk(clk),
        .d(d),
        .rst(rst),
        .set(set),
        .q(q)
    );

    // Clock generation
    always #5 clk = ~clk; // 100MHz clock

    // Test procedure
    initial begin
        // Initialize Inputs
        clk = 0;
        d = 0;
        rst = 1;
        set = 0;

        // Wait 10 ns for global reset to finish
        #10;

        // Remove reset
        rst = 0;
        #10;

        // Apply test sequence
        d = 0; #10;
        d = 1; #10;
        d = 0; #10;
        d = 1; #10;

        // Test reset
        rst = 1; #10;
        rst = 0; #10;

        // Test set
        set = 1; #10;
        set = 0; #10;

        // Finish simulation
        #20 $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time = %0t: clk = %b, d = %b, rst = %b, set = %b, q = %b", $time, clk, d, rst, set, q);
    end

endmodule