import random
import string
import shutil

# Генерация случайного имени файла
def generate_random_filename(length=8, extension='.vba'):
    letters_and_digits = string.ascii_letters + string.digits
    random_name = ''.join(random.choice(letters_and_digits) for _ in range(length))
    return random_name + extension

# Чтение содержимого исходного файла
with open('/workspace/vba_sum_function.vba', 'r', encoding='utf-8') as f:
    vba_content = f.read()

# Генерация случайного имени файла
random_filename = generate_random_filename()
random_filepath = f'/workspace/{random_filename}'

# Сохранение содержимого в новый файл с случайным именем
with open(random_filepath, 'w', encoding='utf-8') as f:
    f.write(vba_content)

print(f"Функция VBA успешно сохранена в файл: {random_filepath}")