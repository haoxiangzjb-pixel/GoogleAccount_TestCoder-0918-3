# Скрипт R для создания диаграммы рассеяния и сохранения в файл со случайным именем

# Генерация случайных данных
set.seed(42) # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)

# Генерация случайного имени файла
random_name <- paste0(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
plot_filename <- paste0("/workspace/", random_name, ".png")

# Создание png файла
png(filename = plot_filename, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(x, y, main = "Scatter Plot", xlab = "X", ylab = "Y", pch = 19, col = "blue")

# Добавление линии тренда
abline(lm(y ~ x), col = "red", lwd = 2)

# Закрытие устройства вывода
dev.off()

cat("График сохранен в файл:", plot_filename, "\n")