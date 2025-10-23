// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
    reg clk;
    reg rst_n;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
    // Assuming the DFF module is named 'dff'
    dff uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end

    // Test sequence
    initial begin
        // Initialize signals
        rst_n = 0;
        d = 0;
        
        // Reset the DFF
        #10;
        rst_n = 1;
        
        // Test different input combinations
        #10;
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

    // Monitor outputs
    initial begin
        $monitor("Time=%0t, CLK=%b, RST_N=%b, D=%b, Q=%b, Q_BAR=%b", 
                 $time, clk, rst_n, d, q, q_bar);
    end
endmodule