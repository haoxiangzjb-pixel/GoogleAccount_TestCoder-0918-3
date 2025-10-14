import random

def process_numbers(numbers):
    """Функция для обработки списка чисел: возведение в квадрат и фильтрация."""
    return [x * x for x in numbers if x * x > 10]

# Основная логика
original_list = [1, 2, 3, 4, 5, 6]
processed_list = process_numbers(original_list)

print(f"Original list: {original_list}")
print(f"Processed list (squared and filtered > 10): {processed_list}")

# Генерация случайного имени файла
file_name = f"output_{random.randint(1000, 9999)}.txt"

# Сохранение результата в файл
with open(file_name, 'w') as f:
    f.write(str(processed_list))

print(f"Result saved to {file_name}")