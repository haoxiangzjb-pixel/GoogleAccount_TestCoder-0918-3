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
	// 启动一个Go协程来打印数字1到10
	go printNumbers(1, 10)

	// 主协程短暂休眠，等待其他协程完成
	// 在实际应用中，通常使用 WaitGroup 或 Channel 来同步
	// 这里为了演示，使用简单的休眠
	time.Sleep(time.Second * 1)
}