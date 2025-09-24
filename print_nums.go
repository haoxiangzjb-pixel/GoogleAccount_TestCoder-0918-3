package main

import (
	"fmt"
	"time"
)

func printNumbers(start, end int) {
	for i := start; i <= end; i++ {
		fmt.Println(i)
	}
}

func main() {
	// Launch a goroutine to print numbers 1 to 10
	go printNumbers(1, 10)

	// Give the goroutine time to finish before the main function exits
	// In a real application, you might use channels or sync.WaitGroup for synchronization.
	// Here, a simple sleep is sufficient for demonstration.
	// time.Sleep(1 * time.Second)

	// Sleep to allow the goroutine to finish printing before the main goroutine exits.
	time.Sleep(100 * time.Millisecond)
}