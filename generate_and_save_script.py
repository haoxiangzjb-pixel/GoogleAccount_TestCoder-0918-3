import random
import string


def generate_random_filename(length=8):
    """Генерирует случайное имя файла."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length)) + ".py"


def create_hello_world_script():
    """Создает скрипт Python, который выводит 'Привет, мир!'."""
    filename = generate_random_filename()
    filepath = f"/workspace/{filename}"

    script_content = """def hello_world():
    print('Привет, мир!')

if __name__ == '__main__':
    hello_world()
"""

    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(script_content)

    print(f"Скрипт сохранен в файл: {filepath}")


if __name__ == '__main__':
    create_hello_world_script()