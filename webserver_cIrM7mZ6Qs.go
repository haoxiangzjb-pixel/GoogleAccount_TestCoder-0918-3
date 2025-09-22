package main

import (
"fmt"
"net/http"
)

// Обработчик для всех запросов
func helloHandler(w http.ResponseWriter, r *http.Request) {
fmt.Fprintf(w, "Hello")
}

// Главная функция
func main() {
// Регистрируем обработчик для корневого пути
http.HandleFunc("/", helloHandler)

// Выводим сообщение о запуске сервера
fmt.Println("Запуск веб-сервера на порту 8080...")

// Запускаем сервер на порту 8080
http.ListenAndServe(":8080", nil)
}
