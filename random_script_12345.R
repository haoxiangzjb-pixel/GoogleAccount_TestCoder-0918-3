# 生成随机数据
data <- data.frame(
  category = c("A", "B", "C", "D"),
  values = c(23, 45, 56, 78)
)

# 创建柱状图
barplot(data$values, names.arg = data$category, main = "Sample Bar Chart", xlab = "Category", ylab = "Values")

# 保存图片为PNG文件
png("bar_chart.png")
barplot(data$values, names.arg = data$category, main = "Sample Bar Chart", xlab = "Category", ylab = "Values")
dev.off()