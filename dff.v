// D Flip-Flop with reset
`timescale 1ns/1ps

module dff(
    input clk,
    input reset,
    input d,
    output reg q,
    output wire q_bar
);

    // Complementary output
    assign q_bar = ~q;

    // D Flip-Flop operation
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;  // Reset Q to 0
        else
            q <= d;  // Store D input value
    end

endmodule