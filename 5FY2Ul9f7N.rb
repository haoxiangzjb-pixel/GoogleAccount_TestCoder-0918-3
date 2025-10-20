#!/usr/bin/env ruby

# Array of elements to iterate through
elements = ["apple", "banana", "cherry", "date", "elderberry"]

# Using each block to iterate through the array and print elements
puts "Using each block to iterate through array:"
elements.each do |element|
  puts element
end

puts "\nUsing block with index:"
elements.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts "\nUsing map block to transform and print:"
capitalized = elements.map do |element|
  element.capitalize
end
puts capitalized

puts "\nUsing select block to filter and print:"
long_names = elements.select do |element|
  element.length > 5
end
puts "Elements with more than 5 characters: #{long_names}"