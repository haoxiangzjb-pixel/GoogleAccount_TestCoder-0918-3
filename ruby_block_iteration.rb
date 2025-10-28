#!/usr/bin/env ruby

# Define an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Using each block to iterate and print elements
puts "Using each block:"
array.each do |element|
  puts element
end

puts "\nUsing map block:"
# Using map to transform and print
doubled = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numeric values: #{doubled}"

puts "\nUsing select block:"
# Using select to filter and print
strings = array.select { |item| item.is_a?(String) }
puts "String elements: #{strings}"

puts "\nUsing with_index block:"
# Using with_index to print elements with their index
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end