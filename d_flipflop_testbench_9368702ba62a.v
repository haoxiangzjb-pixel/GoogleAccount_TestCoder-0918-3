`timescale 1ns/1ps

module d_flipflop_tb();
  
  // Объявление сигналов
  reg clk;
  reg reset;
  reg d;
  wire q;
  
  // Инстанс D-триггера (предполагаем, что модуль называется d_flipflop)
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10 (5+5)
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
    
    // Тест 1: d=1 при следующем фронте
    d = 1;
    #10;
    
    // Тест 2: d=0 при следующем фронте
    d = 0;
    #10;
    
    // Тест 3: d=1 при следующем фронте
    d = 1;
    #10;
    
    // Тест 4: d меняется не на фронте - не должно изменить q
    #2;  // Не на фронте
    d = 0;
    #8;  // Дойдем до следующего фронта
    
    // Завершение симуляции
    #20;
    $finish;
  end
  
  // Мониторинг сигналов
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b", $time, clk, reset, d, q);
  end

endmodule