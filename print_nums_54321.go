package main

import (
	"fmt"
)

func printNumbers(start, end int) {
	for i := start; i <= end; i++ {
		fmt.Println(i)
	}
}

func main() {
	// 启动一个goroutine来打印数字1到10
	go printNumbers(1, 10)

	// 等待一小段时间以确保goroutine有时间执行
	// 在实际应用中，应使用更健壮的同步机制，如sync.WaitGroup
	fmt.Scanln() // 程序会在此等待用户输入，这给了goroutine执行的时间
}