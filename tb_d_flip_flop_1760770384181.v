`timescale 1ns / 1ps

module tb_d_flip_flop;
    reg d, clk, reset;
    wire q;

    // Instantiate the D flip-flop module
    d_flip_flop uut (
        .d(d),
        .clk(clk),
        .reset(reset),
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
        d = 0;
        reset = 1;
        #10;
        reset = 0; // Release reset
        #10;
        d = 1; // Set input high
        #20;
        d = 0; // Set input low
        #20;
        d = 1; // Set input high again
        #20;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time = %0t, D = %b, CLK = %b, Reset = %b, Q = %b", $time, d, clk, reset, q);
    end
endmodule