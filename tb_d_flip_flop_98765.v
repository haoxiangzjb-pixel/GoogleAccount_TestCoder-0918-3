// Testbench for d_flip_flop
module tb_d_flip_flop;

    // Declare inputs and outputs
    reg clk;
    reg rst_n;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop module
    d_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );

    // Generate clock with 10 time units period
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Toggle clk every 5 time units
    end

    // Test sequence
    initial begin
        // Initialize signals
        rst_n = 0;
        d = 0;
        #10; // Wait for a few time units

        // Release reset
        rst_n = 1;
        #10;

        // Test sequence: Apply different D values on clock edges
        d = 1; #10;
        d = 0; #10;
        d = 1; #10;
        d = 0; #10;

        // Finish simulation
        #20;
        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time: %0t, D: %b, Q: %b", $time, d, q);
    end

endmodule