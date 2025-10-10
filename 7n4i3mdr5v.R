
# 这是随机生成的绘图脚本
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# 生成随机的图片文件名
png_name <- paste0(c(sample(c(letters, 0:9), 10), ".png"), collapse="")

# 创建柱状图并保存
png(png_name)
barplot(values, names.arg = categories, main = "Sample Bar Chart", xlab = "Category", ylab = "Value")
dev.off()
cat("Bar chart saved as:", png_name, "
")

