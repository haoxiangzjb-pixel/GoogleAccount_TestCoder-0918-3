// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  
  // D Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instantiate the D Flip-Flop module
  // Assuming a typical DFF module with clock, reset, and data inputs
  d_flip_flop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clock every 5 time units
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles with reset active
    #15;
    
    // Deassert reset
    reset = 0;
    
    // Apply test vectors
    #10 d = 1;     // Set D to 1
    #20 d = 0;     // Set D to 0
    #20 d = 1;     // Set D to 1
    #20 d = 0;     // Set D to 0
    #20 d = 1;     // Set D to 1
    
    // Test reset functionality
    #10 reset = 1; // Activate reset
    #20 reset = 0; // Deactivate reset
    #10 d = 0;     // Set D to 0 after reset
    
    // More test cases
    #20 d = 1;
    #20 d = 0;
    
    // End simulation
    #50 $finish;
  end
  
  // Monitor output signals
  initial begin
    $monitor("Time=%0t | CLK=%b RESET=%b D=%b Q=%b Q_BAR=%b", 
             $time, clk, reset, d, q, q_bar);
  end
  
  // Write output to file
  initial begin
    $dumpfile("dff_testbench.vcd");
    $dumpvars(0, dff_testbench);
  end
  
endmodule