// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South lights: [2] Red, [1] Yellow, [0] Green
    output reg [2:0] ew_light   // East-West lights: [2] Red, [1] Yellow, [0] Green
);

    // Define states
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,
              NS_YELLOW = 3'b010,
              EW_GREEN = 3'b011,
              EW_YELLOW = 3'b100;
              
    reg [2:0] current_state, next_state;
    
    // Timer for state duration
    reg [23:0] timer;  // 24-bit timer for longer durations
    parameter NS_GREEN_TIME = 24'd5000000,  // 5 seconds at 1MHz clock
              NS_YELLOW_TIME = 24'd1000000, // 1 second at 1MHz clock
              EW_GREEN_TIME = 24'd5000000,  // 5 seconds at 1MHz clock
              EW_YELLOW_TIME = 24'd1000000; // 1 second at 1MHz clock
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            timer <= 24'd0;
        end else begin
            current_state <= next_state;
            if (next_state != current_state) begin
                timer <= 24'd0;  // Reset timer when changing states
            end else begin
                timer <= timer + 24'd1;  // Increment timer
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            NS_GREEN: 
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            NS_YELLOW:
                if (timer >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            EW_GREEN:
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            EW_YELLOW:
                if (timer >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            default: next_state = IDLE;
        endcase
    end
    
    // Output logic - lights based on current state
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b100;  // EW: Red
            end
            NS_GREEN: begin
                ns_light = 3'b001;  // NS: Green
                ew_light = 3'b100;  // EW: Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS: Yellow
                ew_light = 3'b100;  // EW: Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b001;  // EW: Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b010;  // EW: Yellow
            end
            default: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b100;  // EW: Red
            end
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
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
        forever #5 clk = ~clk;  // 10ns period = 100MHz, or 100ns period = 10MHz, or 1us period = 1MHz
    end
    
    initial begin
        $dumpfile("traffic_light_controller.vcd");
        $dumpvars(0, tb_traffic_light_controller);
        
        reset = 1;
        #20;
        reset = 0;
        
        #100000000;  // Run simulation for a long time to see multiple cycles
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t ns, State: %b, NS Lights: R=%b Y=%b G=%b, EW Lights: R=%b Y=%b G=%b", 
                 $time, uut.current_state, 
                 ns_light[2], ns_light[1], ns_light[0],
                 ew_light[2], ew_light[1], ew_light[0]);
    end
endmodule