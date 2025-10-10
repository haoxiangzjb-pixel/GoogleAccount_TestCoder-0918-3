# Генерация случайных данных
set.seed(42) # Для воспроизводимости
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)

# Создание случайного имени файла
random_name <- paste0(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
plot_filename <- paste0("/workspace/", random_name, ".png")

# Открытие PNG устройства
png(filename = plot_filename, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(x, y, main = "Scatter Plot", xlab = "X", ylab = "Y", pch = 19, col = "blue")

# Закрытие PNG устройства
dev.off()

# Вывод имени созданного файла
cat("Plot saved to:", plot_filename, "\n")