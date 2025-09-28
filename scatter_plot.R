# Скрипт R для построения диаграммы рассеяния и сохранения в файл со случайным именем

# Генерация случайных данных
set.seed(42) # Для воспроизводимости
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5) # y линейно зависит от x с шумом

# Заголовок и метки осей
title <- "Диаграмма рассеяния (x, y)"
x_label <- "x"
y_label <- "y"

# Построение диаграммы рассеяния
plot(x, y, main = title, xlab = x_label, ylab = y_label)

# Генерация случайного имени файла
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10), collapse = "")
filename <- paste0("/workspace/scatter_plot_", random_string, ".png")

# Сохранение диаграммы в файл PNG
png(filename = filename, width = 800, height = 600)
plot(x, y, main = title, xlab = x_label, ylab = y_label)
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", filename, "\n")