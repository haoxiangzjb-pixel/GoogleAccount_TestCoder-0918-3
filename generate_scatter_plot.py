import matplotlib.pyplot as plt
import numpy as np
import random
import string
import os

# Генерация случайных данных
x = np.random.rand(50)
y = np.random.rand(50)

# Создание диаграммы рассеяния
plt.figure(figsize=(8, 6))
plt.scatter(x, y, alpha=0.7)
plt.title('Scatter Plot')
plt.xlabel('X-axis')
plt.ylabel('Y-axis')

# Генерация случайного имени файла
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.png'

# Сохранение диаграммы в файл
plt.savefig(random_filename)
print(f"Scatter plot saved as {random_filename}")