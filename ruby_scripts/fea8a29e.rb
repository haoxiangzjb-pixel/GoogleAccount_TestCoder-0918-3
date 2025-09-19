# 定义一个包含水果名称的数组
fruits = ["苹果", "香蕉", "橙子", "葡萄", "草莓"]

# 使用 each 方法遍历数组，并使用块打印每个元素
fruits.each do |fruit|
  puts "我喜欢吃#{fruit}"
end