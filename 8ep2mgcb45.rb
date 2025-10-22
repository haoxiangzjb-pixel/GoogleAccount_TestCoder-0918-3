#!/usr/bin/env ruby

# 创建一个示例数组
fruits = ['apple', 'banana', 'orange', 'grape', 'kiwi']

# 使用each块遍历数组并打印每个元素
puts '遍历水果数组：'
fruits.each do |fruit|
  puts fruit
end

# 使用each_with_index块遍历数组并打印每个元素及其索引
puts "\n带索引的遍历："
fruits.each_with_index do |fruit, index|
  puts "索引 #{index}: #{fruit}"
end

# 使用select和each块筛选并打印元素
puts "\n长度大于5的水果："
fruits.select { |fruit| fruit.length > 5 }.each { |fruit| puts fruit }

# 使用map块转换并打印元素
puts "\n大写形式："
fruits.map { |fruit| fruit.upcase }.each { |fruit| puts fruit }
