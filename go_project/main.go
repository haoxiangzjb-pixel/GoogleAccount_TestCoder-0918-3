package main

import (
	"fmt"
	"math/rand"
	"time"
)

func printNumber(num int, ch chan bool) {
	fmt.Println(num)
	ch <- true
}

func main() {
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("random_output_%d.txt", rand.Intn(10000))
	fmt.Printf("Writing to file: %s\n", filename)

	// Create file
	fileChan := make(chan string, 1)
	go func() {
		time.Sleep(100 * time.Millisecond) // Simulate file creation delay
		fileChan <- filename
	}()

	// Print numbers using goroutines
	ch := make(chan bool, 10)
	for i := 1; i <= 10; i++ {
		go printNumber(i, ch)
	}

	// Wait for all goroutines to finish
	for i := 1; i <= 10; i++ {
		<-ch
	}

	// Get filename from goroutine
	outputFile := <-fileChan
	fmt.Printf("All numbers printed. Output directed to %s (simulated).\n", outputFile)
}