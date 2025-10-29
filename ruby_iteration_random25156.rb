#!/usr/bin/env ruby

# Create an example array
fruits = ['apple', 'banana', 'orange', 'grape', 'kiwi']

puts "Using each block to iterate through array and print elements:"
fruits.each do |fruit|
  puts fruit
end

puts "\nUsing each_with_index block to print elements with their index:"
fruits.each_with_index do |fruit, index|
  puts "#{index}: #{fruit}"
end

puts "\nUsing map block to transform and print elements:"
capitalized_fruits = fruits.map { |fruit| fruit.capitalize }
puts "Capitalized fruits: #{capitalized_fruits.join(', ')}"

puts "\nUsing select block to filter and print elements:"
long_name_fruits = fruits.select { |fruit| fruit.length > 5 }
puts "Fruits with name longer than 5 characters: #{long_name_fruits.join(', ')}"

puts "\nUsing a simple block with curly braces syntax:"
fruits.each { |fruit| puts "I like #{fruit}s!" }