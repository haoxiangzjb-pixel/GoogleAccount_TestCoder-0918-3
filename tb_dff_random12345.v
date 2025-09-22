// Testbench for D Flip-Flop
`timescale 1ns / 1ps

module tb_dff;

    // Declare signals
    reg clk;
    reg d;
    wire q;
    wire qn; // Optional inverted output

    // Instantiate the D Flip-Flop
    // Assuming the DFF module is named 'dff'
    dff uut (
        .clk(clk),
        .d(d),
        .q(q),
        .qn(qn)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period clock
    end

    // Stimulus generation
    initial begin
        // Initialize inputs
        d = 0;
        #10; // Wait for initial clock

        // Apply test vectors
        d = 0; #10;
        d = 1; #10;
        d = 0; #10;
        d = 1; #10;
        d = 0; #10;

        // Finish simulation
        #20;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time = %0t: CLK = %b, D = %b, Q = %b, QN = %b", $time, clk, d, q, qn);
    end

endmodule