# Создаем векторы данных
x <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
y <- c(2.1, 3.9, 6.2, 7.8, 10.1, 12.2, 13.8, 16.1, 18.0, 20.1)

# Создаем имя файла с использованием случайного числа
# Формат: scatter_plot_XXXXX.png, где XXXXX - случайное число
random_number <- sample(10000:99999, 1)
filename <- paste0("scatter_plot_", random_number, ".png")

# Сохраняем диаграмму рассеяния в файл PNG
png(filename, width = 800, height = 600)
plot(x, y, main = "Диаграмма рассеяния", xlab = "X", ylab = "Y", pch = 16, col = "blue")
dev.off()

# Выводим имя созданного файла
cat("Диаграмма рассеяния сохранена в файл:", filename, "\n")