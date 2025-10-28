#!/bin/bash

# Получаем список процессов
processes=$(ps aux)

# Генерируем случайное имя файла
randomFileName="processes_$(($RANDOM % 99999)).txt"

# Сохраняем список процессов в файл
echo "$processes" > "$randomFileName"

echo "Список процессов сохранен в файл: $randomFileName"