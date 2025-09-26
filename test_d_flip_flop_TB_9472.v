`timescale 1ns/1ps

module test_d_flip_flop;
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop module
    d_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Toggle clk every 5 time units (10ns period)
    end

    // Test sequence
    initial begin
        // Initialize signals
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);

        // Apply reset
        reset = 1;
        d = 0;
        #10; // Wait for 10ns

        reset = 0; // Release reset
        #10;
        d = 1;     // Set D high
        #10;
        d = 0;     // Set D low
        #10;
        d = 1;     // Set D high again
        #20;       // Wait longer

        // Finish simulation
        $finish;
    end

endmodule