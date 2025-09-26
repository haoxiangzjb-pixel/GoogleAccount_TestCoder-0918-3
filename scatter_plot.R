#!/usr/bin/env Rscript

# Загрузка библиотеки для генерации случайных чисел, если необходимо
# В данном случае используем встроенные функции

# Генерация случайных данных
set.seed(as.numeric(Sys.time())) # Для воспроизводимости при необходимости, можно убрать
n <- 100
x <- rnorm(n)
y <- rnorm(n)

# Создание случайного имени файла для изображения
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Открытие устройства PNG для сохранения графика
png(filename = random_name, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(x, y, main = "Scatter Plot", xlab = "X axis", ylab = "Y axis", pch = 19, col = "blue")

# Закрытие устройства PNG
dev.off()

cat("Scatter plot saved as", random_name, "\n")