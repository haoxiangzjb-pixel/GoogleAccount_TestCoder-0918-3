// Тестовая плата для D-триггера
`timescale 1ns/1ps

module d_flipflop_tb();
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D flip-flop module
    // Предполагаем, что модуль называется d_flipflop с такими же портами
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Тактовый сигнал с периодом 10 нс
    end

    // Тестовые векторы
    initial begin
        // Инициализация
        reset = 1;
        d = 0;
        #10;
        
        // Сброс
        reset = 0;
        #10;
        
        // Проверка работы при различных значениях D
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        // Проверка сброса
        reset = 1;
        #10;
        
        reset = 0;
        #20;
        
        // Завершение симуляции
        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t, CLK: %b, RESET: %b, D: %b, Q: %b, Q_bar: %b", 
                 $time, clk, reset, d, q, q_bar);
    end
endmodule