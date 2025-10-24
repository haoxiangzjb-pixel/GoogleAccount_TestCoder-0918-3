package main

import (
	"fmt"
)

func printNumber(num int, done chan bool) {
	fmt.Println(num)
	done <- true
}

func main() {
	done := make(chan bool)
	
	// 启动10个协程，分别打印1到10
	for i := 1; i <= 10; i++ {
		go printNumber(i, done)
	}
	
	// 等待所有协程完成
	for i := 0; i < 10; i++ {
		<-done
	}
}