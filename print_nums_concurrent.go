package main

import (
	"fmt"
	"sync"
)

func printNumber(wg *sync.WaitGroup, i int) {
	defer wg.Done() // 函数退出时调用 wg.Done()
	fmt.Println(i)
}

func main() {
	var wg sync.WaitGroup

	for i := 1; i <= 10; i++ {
		wg.Add(1) // 启动一个协程前调用 wg.Add(1)
		go printNumber(&wg, i)
	}

	wg.Wait() // 等待所有协程完成
}