# Загрузка необходимых библиотек
library(grDevices) # Для функций графики
library(stats)     # Для статистических функций (генерация данных)

# Генерация случайных данных
set.seed(42) # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- rnorm(n) + x * 0.5 # Немного коррелируем y с x

# Создание данных в виде фрейма
data <- data.frame(x = x, y = y)

# Функция для генерации случайного имени файла
generate_random_filename <- function(ext = "png", prefix = "scatter_plot_") {
  # Генерируем случайную строку из 8 символов
  random_str <- paste0(sample(c(0:9, letters, LETTERS), 8, replace = TRUE), collapse = "")
  # Собираем имя файла
  filename <- paste0(prefix, random_str, ".", ext)
  return(filename)
}

# Генерируем случайное имя файла
plot_filename <- generate_random_filename(ext = "png")

# Открываем PNG-устройство для сохранения графика
png(filename = plot_filename, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(data$x, data$y,
     main = "Scatter Plot of Random Data",
     xlab = "X Variable",
     ylab = "Y Variable",
     pch = 19, # Сплошные точки
     col = rgb(0, 0, 1, alpha = 0.6) # Сlightly transparent blue
)

# Добавление линии тренда
abline(lm(y ~ x, data = data), col = "red", lwd = 2)

# Закрываем PNG-устройство
dev.off()

# Вывод имени созданного файла
cat("Scatter plot saved to:", plot_filename, "\n")