# Скрипт R для создания диаграммы рассеяния и сохранения в файл со случайным именем

# Генерация случайных данных
set.seed(Sys.time())  # Для воспроизводимости при повторном запуске в одну секунду
n <- 100
x <- rnorm(n)
y <- rnorm(n)

# Генерация случайного имени файла
random_name <- paste0("scatter_plot_", format(Sys.time(), "%Y%m%d_%H%M%S_"), sample(1000:9999, 1), ".png")

# Создание диаграммы рассеяния
plot(x, y, main="Scatter Plot", xlab="X values", ylab="Y values")

# Сохранение диаграммы в файл
png(random_name)
plot(x, y, main="Scatter Plot", xlab="X values", ylab="Y values")
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", random_name, "\n")