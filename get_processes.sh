#!/bin/bash

# Генерируем случайное имя файла, используя /dev/urandom
random_filename=$(tr -dc 'a-zA-Z0-9' < /dev/urandom | head -c 12).txt

# Получаем список процессов и сохраняем в файл
# Используем ps с опциями для вывода PID, PPID, CMD, %MEM, %CPU
ps -eo pid,ppid,cmd,%mem,%cpu --no-headers > "$random_filename"

echo "Список процессов сохранен в файл: $random_filename"