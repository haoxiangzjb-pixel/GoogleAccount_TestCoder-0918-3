// Модуль D-триггера
`timescale 1ns/1ps

module d_flipflop(
    input clk,
    input reset,
    input d,
    output reg q,
    output wire q_bar
);

    // Инверсия выхода Q
    assign q_bar = ~q;

    // Синхронный сброс и запись данных
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;
        else
            q <= d;
    end

endmodule