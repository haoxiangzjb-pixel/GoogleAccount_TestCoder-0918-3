// D Flip-Flop with Synchronous Reset
module d_ff_sync_reset (
    input wire clk,
    input wire rst,
    input wire d,
    output reg q
);

always @(posedge clk) begin
    if (rst)
        q <= 1'b0;
    else
        q <= d;
end

endmodule

// Testbench for D Flip-Flop
`timescale 1ns / 1ps

module tb_d_ff_sync_reset;
    // Dump file for waveform viewing
    initial begin
        $dumpfile("d_ff_waveform.vcd");
        $dumpvars(0, tb_d_ff_sync_reset);
    end
    // Declare inputs and outputs
    reg clk;
    reg rst;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop
    d_ff_sync_reset uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );

    // Clock generation
    always #5 clk = ~clk; // 100MHz clock

    // Test procedure
    initial begin
        // Initialize inputs
        clk = 0;
        rst = 1;
        d = 0;

        // Display header
        $display("Time\tCLK\tRST\tD\tQ");
        $display("------------------------");

        // Apply reset
        #15 rst = 0;
        #10 d = 1;
        #10 d = 0;
        #10 d = 1;
        #10 d = 0;
        
        // Test reset during operation
        #5 rst = 1;
        #10 rst = 0;
        
        #20 $finish;
    end

    // Monitor and display signals
    always @(posedge clk) begin
        #1; // Delay to avoid race conditions
        $display("%0t\t%b\t%b\t%b\t%b", $time, clk, rst, d, q);
    end

endmodule