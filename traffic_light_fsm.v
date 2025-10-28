// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with Red, Yellow, and Green lights
// The sequence is: Green -> Yellow -> Red -> Green (with appropriate timing)

module traffic_light_fsm (
    input wire clk,        // System clock
    input wire reset,      // Reset signal
    output reg red,        // Red light output
    output reg yellow,     // Yellow light output
    output reg green       // Green light output
);

// Define states for the traffic light FSM
parameter IDLE = 3'b000;
parameter GREEN_LIGHT = 3'b001;
parameter YELLOW_LIGHT = 3'b010;
parameter RED_LIGHT = 3'b011;

// State register
reg [2:0] current_state, next_state;

// Counter for timing control
reg [23:0] counter;  // 24-bit counter for longer timing
parameter GREEN_TIME = 24'd5000000;   // Green light duration (adjust as needed)
parameter YELLOW_TIME = 24'd1000000;  // Yellow light duration (adjust as needed)
parameter RED_TIME = 24'd6000000;     // Red light duration (adjust as needed)

// State register: updates state on clock edge
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 24'd0;
    end
    else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            counter <= 24'd0;  // Reset counter when state changes
        end
        else begin
            counter <= counter + 1;  // Increment counter
        end
    end
end

// Next state logic: determines next state based on current state and timer
always @(*) begin
    case (current_state)
        IDLE: next_state = GREEN_LIGHT;
        
        GREEN_LIGHT: begin
            if (counter >= GREEN_TIME)
                next_state = YELLOW_LIGHT;
            else
                next_state = GREEN_LIGHT;
        end
        
        YELLOW_LIGHT: begin
            if (counter >= YELLOW_TIME)
                next_state = RED_LIGHT;
            else
                next_state = YELLOW_LIGHT;
        end
        
        RED_LIGHT: begin
            if (counter >= RED_TIME)
                next_state = GREEN_LIGHT;
            else
                next_state = RED_LIGHT;
        end
        
        default: next_state = IDLE;
    endcase
end

// Output logic: sets light outputs based on current state
always @(posedge clk or posedge reset) begin
    if (reset) begin
        red <= 1'b0;
        yellow <= 1'b0;
        green <= 1'b0;
    end
    else begin
        case (current_state)
            IDLE: begin
                red <= 1'b1;    // Red light on during initialization
                yellow <= 1'b0;
                green <= 1'b0;
            end
            GREEN_LIGHT: begin
                red <= 1'b0;
                yellow <= 1'b0;
                green <= 1'b1;
            end
            YELLOW_LIGHT: begin
                red <= 1'b0;
                yellow <= 1'b1;
                green <= 1'b0;
            end
            RED_LIGHT: begin
                red <= 1'b1;
                yellow <= 1'b0;
                green <= 1'b0;
            end
            default: begin
                red <= 1'b0;
                yellow <= 1'b0;
                green <= 1'b0;
            end
        endcase
    end
end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    wire red, yellow, green;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while to observe state transitions
        #100000000;
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | Red: %b | Yellow: %b | Green: %b | State: %s", 
                 $time, reset, red, yellow, green, 
                 uut.current_state == uut.IDLE ? "IDLE" :
                 uut.current_state == uut.GREEN_LIGHT ? "GREEN" :
                 uut.current_state == uut.YELLOW_LIGHT ? "YELLOW" : "RED");
    end
    
    // Write VCD file for waveform viewing
    initial begin
        $dumpfile("traffic_light_fsm.vcd");
        $dumpvars(0, traffic_light_tb);
    end
endmodule