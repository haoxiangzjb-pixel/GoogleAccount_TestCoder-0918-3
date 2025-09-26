`timescale 1ns / 1ps

module d_flip_flop_tb();

    // Объявление сигналов
    reg clk;
    reg d;
    reg reset;
    wire q;

    // Подключение тестируемого модуля (предполагается, что он находится в файле d_flip_flop.v)
    d_flip_flop uut (
        .clk(clk),
        .d(d),
        .reset(reset),
        .q(q)
    );

    // Генерация тактового сигнала (например, 10 МГц)
    initial begin
        clk = 0;
        forever #50 clk = ~clk; // 50ns период -> 10 МГц
    end

    // Основной процесс тестирования
    initial begin
        // Инициализация сигналов
        d = 0;
        reset = 1;

        // Сброс
        #100;
        reset = 0;

        // Тестирование
        #100;
        d = 1;
        #100;
        d = 0;
        #100;
        d = 1;
        #100;

        // Завершение симуляции
        $finish;
    end

endmodule