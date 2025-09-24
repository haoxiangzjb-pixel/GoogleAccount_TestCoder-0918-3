import psutil
import csv
import random
import os

# Получить список всех процессов
processes = []
for proc in psutil.process_iter(['pid', 'name', 'cpu_percent', 'memory_info']):
    try:
        # Получить информацию о процессе
        proc_info = proc.info
        processes.append(proc_info)
    except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
        # Игнорировать ошибки, если процесс завершился или нет доступа
        pass

# Сгенерировать случайное имя файла
random_number = random.randint(0, 9999)
file_name = f"processes_{random_number}.csv"

# Сохранить список процессов в CSV-файл со случайным именем
with open(file_name, mode='w', newline='', encoding='utf-8') as csvfile:
    fieldnames = ['pid', 'name', 'cpu_percent', 'memory_info']
    writer = csv.DictWriter(csvfile, fieldnames=fieldnames)

    writer.writeheader()
    for proc in processes:
        # Преобразовать memory_info в строку для CSV
        proc['memory_info'] = str(proc['memory_info'])
        writer.writerow(proc)

print(f"Список процессов сохранен в файл: {file_name}")