import random
import string
import os

def generate_random_filename(length=10, prefix='script_', suffix='.py'):
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for i in range(length))
    return f'{prefix}{random_part}{suffix}'

def hello_world():
    print('Привет, мир!')

# Генерируем случайное имя файла
filename = generate_random_filename()

# Создаем содержимое файла
script_content = """def hello_world():
    print('Привет, мир!')

hello_world()
"""

# Записываем содержимое в файл
with open(filename, 'w', encoding='utf-8') as f:
    f.write(script_content)

print(f'Файл создан: {filename}')