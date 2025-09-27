import psutil
import csv
import random
import string

# Генерируем случайное имя файла
random_filename = f"processes_{''.join(random.choices(string.ascii_letters + string.digits, k=8))}.csv"

# Открываем файл для записи
with open(random_filename, 'w', newline='', encoding='utf-8') as csvfile:
    # Создаем writer объект
    writer = csv.writer(csvfile)

    # Записываем заголовки
    writer.writerow(['PID', 'Name', 'Status', 'Username'])

    # Получаем список процессов и записываем их в файл
    for proc in psutil.process_iter(['pid', 'name', 'status', 'username']):
        try:
            # Получаем информацию о процессе
            info = proc.info
            # Записываем строку в CSV
            writer.writerow([info['pid'], info['name'], info['status'], info['username']])
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            # Игнорируем ошибки при получении информации о процессе
            pass

print(f"Список процессов сохранен в файл: {random_filename}")