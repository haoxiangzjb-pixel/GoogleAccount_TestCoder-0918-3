// 交通灯状态机 Verilog 实现
// 状态：红灯 -> 绿灯 -> 黄灯 -> 红灯 ...

module traffic_light (
    input wire clk,
    input wire rst_n,
    output reg [2:0] light  // [2]: 红, [1]: 黄, [0]: 绿
);

    // 状态定义
    parameter RED    = 3'b100;
    parameter GREEN  = 3'b001;
    parameter YELLOW = 3'b010;

    reg [1:0] state;
    reg [1:0] next_state;

    // 计数器用于状态切换延时
    reg [31:0] counter;
    parameter DELAY_RED    = 32'd50_000_000;  // 红灯持续时间 (假设50MHz时钟)
    parameter DELAY_GREEN  = 32'd30_000_000;  // 绿灯持续时间
    parameter DELAY_YELLOW = 32'd5_000_000;   // 黄灯持续时间

    // 当前状态输出逻辑
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= RED;
            light <= RED;
        end else begin
            state <= next_state;
            case (next_state)
                RED:    light <= RED;
                GREEN:  light <= GREEN;
                YELLOW: light <= YELLOW;
                default: light <= RED;
            endcase
        end
    end

    // 下一状态逻辑
    always @(*) begin
        case (state)
            RED: begin
                if (counter >= DELAY_RED)
                    next_state = GREEN;
                else
                    next_state = RED;
            end
            GREEN: begin
                if (counter >= DELAY_GREEN)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
            end
            YELLOW: begin
                if (counter >= DELAY_YELLOW)
                    next_state = RED;
                else
                    next_state = YELLOW;
            end
            default: next_state = RED;
        endcase
    end

    // 计数器逻辑
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 32'd0;
        end else begin
            case (state)
                RED: begin
                    if (counter >= DELAY_RED)
                        counter <= 32'd0;
                    else
                        counter <= counter + 1'b1;
                end
                GREEN: begin
                    if (counter >= DELAY_GREEN)
                        counter <= 32'd0;
                    else
                        counter <= counter + 1'b1;
                end
                YELLOW: begin
                    if (counter >= DELAY_YELLOW)
                        counter <= 32'd0;
                    else
                        counter <= counter + 1'b1;
                end
                default: counter <= 32'd0;
            endcase
        end
    end

endmodule
