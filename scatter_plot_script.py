import matplotlib.pyplot as plt
import numpy as np
import datetime
import os

# Генерация случайных данных
np.random.seed(123)  # Для воспроизводимости
x = np.random.normal(50, 10, 100)
y = 2 * x + np.random.normal(0, 5, 100)

# Создание диаграммы рассеяния
plt.figure(figsize=(8, 6))
plt.scatter(x, y, color='blue')
plt.title('Диаграмма рассеяния')
plt.xlabel('X')
plt.ylabel('Y')
plt.grid(True)

# Сохранение графика в файл
timestamp = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
filename = f"scatter_plot_{timestamp}.png"

# Проверим, существует ли каталог plots, если нет - создадим его
if not os.path.exists('plots'):
    os.makedirs('plots')

filepath = os.path.join('plots', filename)
plt.savefig(filepath)
plt.close()

print(f"Диаграмма рассеяния сохранена в файл: {filepath}")