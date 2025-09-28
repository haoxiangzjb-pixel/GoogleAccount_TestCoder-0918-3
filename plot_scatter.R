# Генерация случайных данных
set.seed(42)  # Для воспроизводимости
x <- rnorm(100)
y <- rnorm(100)

# Создание диаграммы рассеяния
plot(x, y, main="Диаграмма рассеяния", xlab="X", ylab="Y")

# Генерация случайного имени файла
random_filename <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Сохранение диаграммы в файл
png(random_filename)
plot(x, y, main="Диаграмма рассеяния", xlab="X", ylab="Y")
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", random_filename, "\n")