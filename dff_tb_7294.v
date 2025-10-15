`timescale 1ns/1ps

module dff_testbench();
  
  // Объявление сигналов
  reg clk;
  reg rst_n;
  reg d;
  wire q;
  wire q_bar;
  
  // Подключение тестируемого модуля (предполагается, что он называется d_flipflop)
  d_flipflop uut (
    .clk(clk),
    .rst_n(rst_n),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Генерация тактового сигнала (10 нс период)
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Переключение каждые 5 нс, период 10 нс
  end
  
  // Основной процесс тестирования
  initial begin
    // Инициализация сигналов
    d = 0;
    rst_n = 0;
    
    // Сброс
    #15;
    rst_n = 1;
    
    // Тестирование различных входных комбинаций
    #10;
    d = 1;
    #20;
    d = 0;
    #20;
    d = 1;
    #20;
    d = 0;
    
    // Завершение симуляции
    #20;
    $finish;
  end
  
  // Мониторинг сигналов
  initial begin
    $monitor("Time: %0t | CLK: %b RST_N: %b D: %b Q: %b Q_BAR: %b", $time, clk, rst_n, d, q, q_bar);
  end

endmodule