#!/usr/bin/env ruby

# Create an array of sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Use a block to iterate through the array and print each element
puts "Iterating through the array using a block:"
array.each do |element|
  puts element
end

puts "\nUsing the map method with a block to print elements:"
array.map { |element| puts element }

puts "\nUsing the each_with_index method with a block:"
array.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end