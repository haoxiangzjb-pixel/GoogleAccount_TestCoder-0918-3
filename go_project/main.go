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
	filename := fmt.Sprintf("random_file_%d.go", rand.Intn(10000))
	fmt.Printf("This program would typically be saved as: %s\n", filename)

	ch := make(chan bool, 1)

	for i := 1; i <= 10; i++ {
		go printNumber(i, ch)
		<-ch // Wait for the goroutine to finish
	}

	// Give the last goroutine a moment to print its output
	time.Sleep(100 * time.Millisecond)
}