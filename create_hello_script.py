import random
import string
import os

def generate_random_filename(length=10, prefix='script_', suffix='.py'):
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(length))
    return f'{prefix}{random_part}{suffix}'

def create_hello_file():
    random_filename = generate_random_filename()

    # Проверяем, существует ли файл, на всякий случай
    while os.path.exists(random_filename):
        random_filename = generate_random_filename()

    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write('def hello_function():\n    print(\'Привет, мир!\')\n\nhello_function()\n')

    print(f'Файл создан: {random_filename}')
    return random_filename

if __name__ == '__main__':
    create_hello_file()