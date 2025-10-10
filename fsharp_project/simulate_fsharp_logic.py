import random
import string
from datetime import datetime

def process_numbers(numbers):
    """Симуляция F# функции обработки чисел."""
    # Фильтруем положительные числа
    filtered = [x for x in numbers if x > 0]
    # Возводим в квадрат
    squared = [x * x for x in filtered]
    # Разворачиваем список
    reversed_list = list(reversed(squared))
    return reversed_list

def main():
    input_list = [1, -2, 3, 4, -5, 6, 7]
    processed = process_numbers(input_list)
    print(f"Original list: {input_list}")
    print(f"Processed list: {processed}")

    # Генерируем случайное имя файла
    # Используем метку времени для уникальности, как в F# примере
    random_filename = f"output_{datetime.now().timestamp() % 1000000:.0f}.txt"

    with open(random_filename, 'w') as file:
        file.write(f"Original list: {input_list}\n")
        file.write(f"Processed list: {processed}\n")

    print(f"Result saved to {random_filename}")

if __name__ == "__main__":
    main()