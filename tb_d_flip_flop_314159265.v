// Testbench for D Flip-Flop
// Filename: tb_d_flip_flop_314159265.v

`timescale 1ns / 1ps

module tb_d_flip_flop;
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
        forever #5 clk = ~clk; // 10ns period
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        #10;

        // Release reset
        reset = 0;
        #10;

        // Apply test vectors
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        d = 0;
        #20;

        // End simulation
        $finish;
    end

    // Monitor output
    initial begin
        $monitor("Time: %0t, D: %b, Q: %b", $time, d, q);
    end

endmodule