#!/bin/bash

# Создаем временный файл с случайным именем
output_file=$(mktemp ./processes.XXXXXX.csv)

# Получаем список процессов и сохраняем в файл
ps aux | awk 'BEGIN { OFS="," } { print $1, $2, $3, $4, $11 }' > "$output_file"

# Выводим имя созданного файла
echo "Список процессов сохранен в файл: $output_file"