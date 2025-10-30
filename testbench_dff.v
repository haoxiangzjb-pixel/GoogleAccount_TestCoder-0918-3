// Testbench para um D Flip-Flop
`timescale 1ns/1ps

module testbench_dff();

  reg clk;
  reg rst_n;
  reg d;
  wire q;

  // Instancia o D Flip-Flop (supondo que esteja em um arquivo DFF.v)
  // DFF uut (
  //   .clk(clk),
  //   .rst_n(rst_n),
  //   .d(d),
  //   .q(q)
  // );

  // Geração de clock
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // Clock de 10ns de período (50MHz)
  end

  // Testes
  initial begin
    // Inicializa sinais
    d = 0;
    rst_n = 0;

    // Reset
    #10;
    rst_n = 1;
    #10;

    // Testa entradas
    d = 1;
    #20;
    d = 0;
    #20;
    d = 1;
    #20;
    d = 0;
    #20;

    $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("Tempo: %0t | D: %b | Q: %b | RST_N: %b", $time, d, q, rst_n);
  end

endmodule