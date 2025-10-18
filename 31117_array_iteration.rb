#!/usr/bin/env ruby

# Ruby script to demonstrate using blocks to iterate through an array and print elements

# Define an array of elements
array = [1, 2, 3, 4, 5, "hello", "world", 6.28, true, false]

puts "Original array: #{array}"

puts "\nUsing each block to iterate through array elements:"
array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing each block with index:"
array.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end

puts "\nUsing select block to filter elements (only numbers):"
numbers = array.select { |element| element.is_a?(Numeric) }
puts "Numbers: #{numbers}"

puts "\nUsing map block to transform elements:"
doubled_numbers = array.select { |element| element.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"

puts "\nUsing collect block (same as map) to transform elements:"
string_elements = array.select { |element| element.is_a?(String) }.collect { |str| str.upcase }
puts "Uppercase strings: #{string_elements}"