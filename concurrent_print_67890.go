package main

import (
	"fmt"
)

func printNumber(num int) {
	fmt.Println(num)
}

func main() {
	for i := 1; i <= 10; i++ {
		go printNumber(i)
	}

	// Small sleep or a more robust synchronization mechanism like sync.WaitGroup
	// is needed here to ensure the main function doesn't exit before the goroutines finish.
	// For simplicity in this example, we'll use a simple sleep-like construct with a channel.
	done := make(chan bool)

	// Goroutine to close the 'done' channel after a short simulated delay
	go func() {
		// Simulate a small delay to let other goroutines print
		// In real code, use time.Sleep or, better, sync.WaitGroup
		for i := 1; i <= 10; i++ {
			go func(n int) {
				printNumber(n)
				if n == 10 { // Wait for the last goroutine spawned by the loop
					done <- true
				}
			}(i)
		}
	}()

	<-done // Wait for the signal to close
}