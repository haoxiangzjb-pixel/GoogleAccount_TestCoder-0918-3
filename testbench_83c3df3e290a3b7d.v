// Testbench for D-Flip-Flop
module dff_testbench;
  
  // D-Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instantiate the D-Flip-Flop module
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // Toggle clock every 5 time units
  end
  
  // Test stimulus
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
    #10 d = 0;     // Set D to 0
    #10 d = 1;     // Set D to 1
    #10 d = 0;     // Set D to 0
    
    // Test reset functionality
    #5 reset = 1;  // Assert reset
    #10 reset = 0; // Deassert reset
    #10 d = 1;     // Set D to 1
    
    // Continue with more tests
    #10 d = 0;
    #10 d = 1;
    
    // End simulation
    #20 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule