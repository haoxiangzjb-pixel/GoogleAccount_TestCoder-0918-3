import random
import string
import os

def calculate_mean(data):
    """
    Функция для вычисления среднего значения списка чисел.
    Имитирует поведение функции mean() в MATLAB.
    """
    if not data:
        raise ValueError("Список данных пуст")
    return sum(data) / len(data)

def save_mean_to_random_file(data, directory="/workspace/matlab_like_function"):
    """
    Вычисляет среднее значение для списка 'data',
    генерирует псевдослучайное имя файла и сохраняет результат в этот файл.
    """
    mean_value = calculate_mean(data)
    # Генерация случайного имени файла (буквы и цифры, длина 10)
    random_filename = "mean_result_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".txt"
    filepath = os.path.join(directory, random_filename)

    with open(filepath, 'w') as f:
        f.write(f"Среднее значение: {mean_value}\n")

    print(f"Среднее значение {mean_value} сохранено в файл: {filepath}")
    return filepath

# Пример использования
if __name__ == "__main__":
    sample_data = [10, 20, 30, 40, 50]
    save_mean_to_random_file(sample_data)