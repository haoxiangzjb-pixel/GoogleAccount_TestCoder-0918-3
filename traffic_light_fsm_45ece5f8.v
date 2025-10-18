// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West light: [2]Red, [1]Yellow, [0]Green
);

    // Define states
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,
              NS_YELLOW = 3'b010,
              EW_GREEN = 3'b011,
              EW_YELLOW = 3'b100;

    reg [2:0] current_state, next_state;

    // Clock divider to slow down state transitions
    reg [23:0] counter;
    wire clk_slow;
    
    assign clk_slow = counter[20]; // Divided clock signal

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Counter for slow clock
    always @(posedge clk or posedge reset) begin
        if (reset)
            counter <= 24'b0;
        else
            counter <= counter + 1'b1;
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE:       next_state = NS_GREEN;
            NS_GREEN:   next_state = (clk_slow) ? NS_YELLOW : NS_GREEN;
            NS_YELLOW:  next_state = (clk_slow) ? EW_GREEN : NS_YELLOW;
            EW_GREEN:   next_state = (clk_slow) ? EW_YELLOW : EW_GREEN;
            EW_YELLOW:  next_state = (clk_slow) ? NS_GREEN : EW_YELLOW;
            default:    next_state = IDLE;
        endcase
    end

    // Output logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            ns_light <= 3'b100; // Red
            ew_light <= 3'b100; // Red
        end
        else begin
            case (current_state)
                IDLE: begin
                    ns_light <= 3'b100; // Red
                    ew_light <= 3'b100; // Red
                end
                NS_GREEN: begin
                    ns_light <= 3'b001; // Green
                    ew_light <= 3'b100; // Red
                end
                NS_YELLOW: begin
                    ns_light <= 3'b010; // Yellow
                    ew_light <= 3'b100; // Red
                end
                EW_GREEN: begin
                    ns_light <= 3'b100; // Red
                    ew_light <= 3'b001; // Green
                end
                EW_YELLOW: begin
                    ns_light <= 3'b100; // Red
                    ew_light <= 3'b010; // Yellow
                end
                default: begin
                    ns_light <= 3'b100; // Red
                    ew_light <= 3'b100; // Red
                end
            endcase
        end
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10 time units period
    end

    initial begin
        $display("Time, NS_Light, EW_Light, NS_Color, EW_Color");
        $monitor("%0t, %b, %b, %s, %s", 
                 $time, 
                 ns_light, 
                 ew_light,
                 (ns_light == 3'b001) ? "Green" : 
                 (ns_light == 3'b010) ? "Yellow" : "Red",
                 (ew_light == 3'b001) ? "Green" : 
                 (ew_light == 3'b010) ? "Yellow" : "Red");

        reset = 1;
        #20;
        reset = 0;
        
        #500; // Run simulation for 500 time units
        $finish;
    end

endmodule