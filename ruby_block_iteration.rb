#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Using each block to iterate through array:"
array.each do |element|
  puts element
end

puts "\nUsing each block with curly braces:"
array.each { |element| puts "Element: #{element}" }

puts "\nUsing map/select to transform/filter and then print:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * num }
puts "Squared numbers from the array: #{squared_numbers}"

puts "\nUsing block with index:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end