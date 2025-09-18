// Testbench for D Flip-Flop
// File name: tb_dff_random123.v

`timescale 1ns / 1ps

module tb_dff();

    // Declare inputs and outputs
    reg clk;
    reg d;
    wire q;
    wire qn; // Optional inverted output

    // Instantiate the D Flip-Flop module (assuming it's named dff)
    dff uut (
        .CLK(clk),
        .D(d),
        .Q(q),
        .QN(qn)
    );

    // Clock generation
    always begin
        #5 clk = ~clk; // 10ns clock period
    end

    // Test stimulus
    initial begin
        // Initialize inputs
        clk = 0;
        d = 0;
        
        // Apply test vectors
        #10 d = 0; // Hold 0
        #10 d = 1; // Set 1
        #10 d = 0; // Reset to 0
        #10 d = 1; // Set 1 again
        #10 d = 1; // Hold 1
        #10 d = 0; // Reset to 0
        #10 $finish; // End simulation
    end

    // Monitor outputs
    initial begin
        $monitor("Time = %0t: CLK = %b, D = %b, Q = %b, QN = %b", $time, clk, d, q, qn);
    end

endmodule