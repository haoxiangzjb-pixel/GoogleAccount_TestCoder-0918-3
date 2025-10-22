#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5, true, false]

# 使用each块遍历数组并打印每个元素
puts "遍历数组并打印元素："
array.each do |element|
  puts element
end

puts "\n使用块的其他遍历方式："

# 使用each_with_index块遍历数组并打印每个元素及其索引
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end

puts "\n使用map块转换数组元素："
# 使用map块创建新数组并打印
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "数字元素翻倍: #{doubled_numbers}"