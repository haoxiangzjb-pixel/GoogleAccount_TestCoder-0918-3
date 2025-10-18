#!/bin/bash

# Скрипт для создания резервной копии файла
# Использование: ./backup_script.sh <имя_файла_для_резервного_копирования>

if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

file_to_backup="$1"

if [ ! -f "$file_to_backup" ]; then
    echo "Файл $file_to_backup не существует или не является файлом"
    exit 1
fi

# Создание резервной копии с добавлением .backup к имени файла
backup_name="${file_to_backup}.backup"
cp "$file_to_backup" "$backup_name"

echo "Резервная копия файла $file_to_backup создана как $backup_name"