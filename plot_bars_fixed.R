# 定义一个函数来生成随机文件名
random_file_name <- function(ext) {
  paste0(c(sample(c(letters, 0:9), 10), ".", ext), collapse="")
}

# 创建示例数据
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# 生成随机的R脚本文件名
r_script_name <- random_file_name("R")

# 将此脚本本身保存为一个随机命名的.R文件
# 这里为了演示，我们创建另一个脚本来画图
plot_script_content <- '
# 这是随机生成的绘图脚本
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# 生成随机的图片文件名
png_name <- paste0(c(sample(c(letters, 0:9), 10), ".png"), collapse="")

# 创建柱状图并保存
png(png_name)
barplot(values, names.arg = categories, main = "Sample Bar Chart", xlab = "Category", ylab = "Value")
dev.off()
cat("Bar chart saved as:", png_name, "\n")
'

# 写入随机命名的R脚本
writeLines(plot_script_content, r_script_name)

# 执行生成的R脚本
source(r_script_name)

cat("Plot script generated and executed as:", r_script_name, "\n")