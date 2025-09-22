# Генерация случайных данных
set.seed(123) # Для воспроизводимости
x <- rnorm(100, mean = 50, sd = 10)
y <- 2 * x + rnorm(100, mean = 0, sd = 5)

# Создание диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния",
     xlab = "X",
     ylab = "Y",
     pch = 19, 
     col = "blue")

# Сохранение графика в файл
filename <- paste0("scatter_plot_", format(Sys.time(), "%Y%m%d_%H%M%S"), ".png")
png(filename)
plot(x, y, 
     main = "Диаграмма рассеяния",
     xlab = "X",
     ylab = "Y",
     pch = 19, 
     col = "blue")
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", filename, "\n")