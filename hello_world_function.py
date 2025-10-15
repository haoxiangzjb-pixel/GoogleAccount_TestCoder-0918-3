import tempfile

def hello_world():
    print('Привет, мир!')

# Создаём файл с уникальным именем
with tempfile.NamedTemporaryFile(mode='w', delete=False, suffix='.py', prefix='hello_', dir='/workspace') as temp_file:
    # Записываем функцию в файл
    temp_file.write("def hello_world():\n    print('Привет, мир!')\n")
    print(f"Файл сохранён как: {temp_file.name}")