import numpy as np
import matplotlib.pyplot as plt
import random

# Gerar dados de exemplo para múltiplas linhas
x = np.linspace(0, 10, 100)
y1 = np.sin(x)
y2 = np.cos(x)
y3 = np.sin(x) * np.cos(x)
y4 = 0.5 * np.sin(2*x)

# Criar o gráfico com múltiplas linhas
plt.figure(figsize=(10, 6))
plt.plot(x, y1, 'r-', linewidth=2, label='sin(x)')  # linha vermelha
plt.plot(x, y2, 'b--', linewidth=2, label='cos(x)')  # linha azul tracejada
plt.plot(x, y3, 'g:', linewidth=2, label='sin(x)*cos(x)')  # linha verde pontilhada
plt.plot(x, y4, 'm-.', linewidth=2, label='0.5*sin(2x)')  # linha magenta tracejada-pontilhada

# Adicionar título e rótulos
plt.title('Gráfico com Múltiplas Linhas')
plt.xlabel('X')
plt.ylabel('Y')
plt.legend()
plt.grid(True)

# Gerar nome aleatório para o arquivo
random_num = random.randint(100000, 999999)
filename = f'grafico_aleatorio_{random_num}.png'

# Salvar o gráfico em arquivo com nome aleatório
plt.savefig(filename)
plt.show()

print(f'Gráfico salvo como: {filename}')