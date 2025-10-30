package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan int) {
	// Produz números aleatórios e envia para o canal
	for i := 0; i < 10; i++ {
		ch <- rand.Intn(100) // Envia número aleatório entre 0 e 99
		time.Sleep(time.Millisecond * 100) // Pequena pausa para simular processamento
	}
	close(ch) // Fecha o canal quando terminar
}

func consumer(ch chan int, filename string) {
	// Recebe dados do canal e escreve no arquivo
	file, err := os.Create(filename)
	if err != nil {
		fmt.Printf("Erro ao criar arquivo: %v\n", err)
		return
	}
	defer file.Close()

	for value := range ch { // Lê todos os valores do canal até ser fechado
		fmt.Printf("Recebido: %d\n", value)
		// Escreve o valor no arquivo
		fmt.Fprintf(file, "%d\n", value)
	}
	
	fmt.Printf("Dados salvos no arquivo: %s\n", filename)
}

func main() {
	// Gera nome aleatório para o arquivo
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("dados_%d.txt", rand.Intn(10000))
	
	// Cria canal para comunicação entre goroutines
	ch := make(chan int)
	
	// Inicia goroutine produtora
	go producer(ch)
	
	// Inicia goroutine consumidora (que também salva no arquivo)
	go consumer(ch, filename)
	
	// Aguarda um pouco para garantir que as goroutines terminem
	time.Sleep(time.Second * 2)
	
	fmt.Println("Programa concluído!")
}