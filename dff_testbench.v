// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;

    // D Flip-Flop inputs and outputs
    reg clk;
    reg reset;
    reg d;
    wire q, q_bar;

    // Instantiate the D Flip-Flop module
    // Note: This assumes a module named 'dff' with inputs clk, reset, d and outputs q, q_bar
    dff uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation - 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clk every 5ns (10ns period)
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Display header
        $display("Time\t\tReset\tD\tQ\tQ_bar");
        $display("----\t\t-----\t--\t--\t-----");
        
        // Wait for a bit before starting tests
        #10;
        
        // Test 1: Reset operation
        $display("%0t ns\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        #10;
        
        // Release reset and test with d=0
        reset = 0;
        d = 0;
        #10;
        $display("%0t ns\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Test with d=1
        d = 1;
        #20;  // Wait for 2 clock cycles
        $display("%0t ns\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Change d to 0 at posedge
        @(posedge clk);
        d = 0;
        #20;  // Wait for 2 clock cycles
        $display("%0t ns\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Test reset again
        reset = 1;
        #10;
        $display("%0t ns\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Test release reset with d=1
        reset = 0;
        d = 1;
        #20;
        $display("%0t ns\t\t%b\t%b\t%b\t%b", $time, reset, d, q, q_bar);
        
        // Finish simulation
        #20;
        $finish;
    end

    // Monitor changes
    initial begin
        $monitor("At %0t ns: clk=%b, reset=%b, d=%b, q=%b, q_bar=%b", $time, clk, reset, d, q, q_bar);
    end

endmodule