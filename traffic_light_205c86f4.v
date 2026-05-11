`timescale 1ns / 1ps

module traffic_light (
    input wire clk,
    input wire rst_n,
    output reg [2:0] light  // light[2]: red, light[1]: yellow, light[0]: green
);

    // State definition
    localparam S_RED    = 3'b001;
    localparam S_GREEN  = 3'b010;
    localparam S_YELLOW = 3'b100;

    reg [2:0] current_state;
    reg [2:0] next_state;

    // Counter for timing (assuming 50MHz clock)
    // Red: 5s, Green: 3s, Yellow: 1s
    localparam CNT_RED_MAX    = 50_000_000 - 1;
    localparam CNT_GREEN_MAX  = 30_000_000 - 1;
    localparam CNT_YELLOW_MAX = 10_000_000 - 1;

    reg [25:0] counter;
    reg [25:0] max_count;

    // Sequential logic: state register
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= S_RED;
        else
            current_state <= next_state;
    end

    // Sequential logic: counter
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 0;
            max_count <= CNT_RED_MAX;
        end else begin
            if (counter >= max_count) begin
                counter <= 0;
                // Update max_count based on next state
                case (next_state)
                    S_RED:    max_count <= CNT_RED_MAX;
                    S_GREEN:  max_count <= CNT_GREEN_MAX;
                    S_YELLOW: max_count <= CNT_YELLOW_MAX;
                    default:  max_count <= CNT_RED_MAX;
                endcase
            end else begin
                counter <= counter + 1;
            end
        end
    end

    // Combinational logic: next state
    always @(*) begin
        case (current_state)
            S_RED: begin
                if (counter >= CNT_RED_MAX)
                    next_state = S_GREEN;
                else
                    next_state = S_RED;
            end
            S_GREEN: begin
                if (counter >= CNT_GREEN_MAX)
                    next_state = S_YELLOW;
                else
                    next_state = S_GREEN;
            end
            S_YELLOW: begin
                if (counter >= CNT_YELLOW_MAX)
                    next_state = S_RED;
                else
                    next_state = S_YELLOW;
            end
            default: next_state = S_RED;
        endcase
    end

    // Output logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            light <= S_RED;
        else
            light <= current_state;
    end

endmodule
