import json
import random
import string
from datetime import datetime

# Определяем класс, эквивалентный Rust-структуре User
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

def generate_random_filename():
    """Генерирует случайное имя файла с префиксом user_data_"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"user_data_{timestamp}_{random_part}.json"

def main():
    # Создаем экземпляр пользователя
    user = User("John Doe", 30)
    
    # Преобразуем в словарь для JSON
    user_dict = {
        "name": user.name,
        "age": user.age
    }
    
    # Генерируем случайное имя файла
    filename = generate_random_filename()
    
    # Сохраняем в файл
    with open(filename, 'w', encoding='utf-8') as f:
        json.dump(user_dict, f, ensure_ascii=False, indent=2)
    
    print(f"Данные пользователя сохранены в файл: {filename}")

if __name__ == "__main__":
    main()