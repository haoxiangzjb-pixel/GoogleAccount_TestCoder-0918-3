# 使用Ruby块遍历数组并打印元素

# 定义一个数组
my_array = ["apple", "banana", "cherry", "date"]

# 使用 .each 块遍历数组
my_array.each do |element|
  puts element
end

# 也可以使用花括号语法
puts "\nUsing curly braces:"
my_array.each { |element| puts element }