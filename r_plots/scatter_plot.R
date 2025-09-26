# Генерация случайных данных
n <- 100  # количество точек
x <- rnorm(n)
y <- rnorm(n)

# Генерация случайного имени файла
random_name <- paste0("plot_", sample(10000:99999, 1), ".png")

# Открытие устройства для записи PNG
png(random_name, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(x, y, main = "Scatter Plot of Random Data", xlab = "X axis", ylab = "Y axis")

# Закрытие устройства (сохранение файла)
dev.off()

cat("Plot saved as:", random_name, "\n")