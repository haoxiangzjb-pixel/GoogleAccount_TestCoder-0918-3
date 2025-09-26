# Загрузка необходимых библиотек
library(grDevices)
library(graphics)

# Генерация случайных данных
set.seed(42) # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- rnorm(n)

# Создание случайного имени файла для изображения
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Открытие PNG устройства с случайным именем файла
png(random_name, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(x, y, main = "Scatter Plot", xlab = "X-axis", ylab = "Y-axis", pch = 19, col = "blue")

# Закрытие PNG устройства
dev.off()

# Вывод имени созданного файла
cat("Scatter plot saved as:", random_name, "\n")