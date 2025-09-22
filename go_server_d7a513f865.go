package main

import (
"fmt"
"net/http"
)

// Обработчик HTTP-запросов
func helloHandler(w http.ResponseWriter, r *http.Request) {
fmt.Fprintf(w, "Hello")
}

// Главная функция
func main() {
// Регистрация обработчика для корневого пути "/"
http.HandleFunc("/", helloHandler)

// Вывод сообщения о запуске сервера
fmt.Println("Запуск веб-сервера на порту 8080...")

// Запуск сервера
http.ListenAndServe(":8080", nil)
}
