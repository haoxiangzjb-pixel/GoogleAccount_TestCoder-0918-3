import random
import string
import os

# Определение данных пользователя
user_data = {
    "name": "Алексей",
    "age": 30
}

# Генерация случайного имени файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".txt"

# Запись данных в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write(f"Имя: {user_data['name']}\n")
    f.write(f"Возраст: {user_data['age']}\n")

print(f"Файл с данными пользователя создан: {random_filename}")
print(f"Содержимое файла:")
print(f"Имя: {user_data['name']}")
print(f"Возраст: {user_data['age']}")