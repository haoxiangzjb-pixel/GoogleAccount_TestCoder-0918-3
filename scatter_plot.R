#!/usr/bin/env Rscript

# Загрузка графических библиотек (если нужно использовать ggplot2, раскомментируйте)
# library(ggplot2)

# Генерация случайных данных
set.seed(42)  # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- rnorm(n)

# Создание случайного имени файла для изображения
random_name <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Открытие PNG устройства
png(random_name, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(x, y, main = "Scatter Plot", xlab = "X", ylab = "Y", pch = 19, col = "blue")

# Закрытие PNG устройства
dev.off()

# Вывод имени созданного файла
cat("Scatter plot saved as:", random_name, "\n")