import psutil
import uuid

# Генерация случайного имени файла
random_filename = str(uuid.uuid4()) + ".txt"

# Получение списка процессов
processes = psutil.process_iter()

# Открытие файла для записи
with open(random_filename, "w") as f:
    # Запись информации о каждом процессе в файл
    for process in processes:
        try:
            # Получение основной информации о процессе
            proc_info = process.as_dict(attrs=['pid', 'name', 'username'])
            f.write(f"{proc_info}\n")
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            # Игнорирование процессов, к которым нет доступа
            pass

print(f"Список процессов сохранен в файл: {random_filename}")