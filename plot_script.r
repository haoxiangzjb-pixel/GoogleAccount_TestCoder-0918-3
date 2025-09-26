# 生成随机数作为文件名的一部分
random_suffix <- sample(1000:9999, 1)

# 创建一个简单的数据集
data <- data.frame(
  category = c("A", "B", "C", "D"),
  value = c(10, 15, 7, 12)
)

# 绘制柱状图
barplot(data$value, names.arg = data$category, main = "Simple Bar Chart", xlab = "Category", ylab = "Value")

# 将绘图保存为图片文件，例如 PNG
png_filename <- paste0("barplot_", random_suffix, ".png")
png(png_filename, width = 600, height = 400)
barplot(data$value, names.arg = data$category, main = "Simple Bar Chart", xlab = "Category", ylab = "Value")
dev.off()

cat("Bar plot saved as:", png_filename, "\n")

# 将R代码保存到一个随机命名的.r文件中
r_code <- '
# 生成随机数作为文件名的一部分
random_suffix <- sample(1000:9999, 1)

# 创建一个简单的数据集
data <- data.frame(
  category = c("A", "B", "C", "D"),
  value = c(10, 15, 7, 12)
)

# 绘制柱状图
barplot(data$value, names.arg = data$category, main = "Simple Bar Chart", xlab = "Category", ylab = "Value")

# 将绘图保存为图片文件，例如 PNG
png_filename <- paste0("barplot_", random_suffix, ".png")
png(png_filename, width = 600, height = 400)
barplot(data$value, names.arg = data$category, main = "Simple Bar Chart", xlab = "Category", ylab = "Value")
dev.off()

cat("Bar plot saved as:", png_filename, "\n")
'

r_file_name <- paste0("plot_script_", random_suffix, ".r")
writeLines(r_code, r_file_name)

cat("R script saved as:", r_file_name, "\n")
