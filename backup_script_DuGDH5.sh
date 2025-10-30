#!/bin/bash

# Скрипт для создания резервной копии файла
# Использование: ./backup_script.sh <исходный_файл> [путь_к_резервной_копии]

if [ $# -lt 1 ]; then
    echo "Использование: $0 <исходный_файл> [путь_к_резервной_копии]"
    exit 1
fi

SOURCE_FILE="$1"
BACKUP_PATH="${2:-${SOURCE_FILE}.backup}"

if [ ! -f "$SOURCE_FILE" ]; then
    echo "Ошибка: файл $SOURCE_FILE не существует"
    exit 1
fi

cp "$SOURCE_FILE" "$BACKUP_PATH"

if [ $? -eq 0 ]; then
    echo "Резервная копия файла $SOURCE_FILE создана: $BACKUP_PATH"
else
    echo "Ошибка при создании резервной копии"
    exit 1
fi