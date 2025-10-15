#!/usr/bin/env ruby

# Create an array of sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Using each block to iterate through the array and print elements
puts "Iterating through array using block:"
array.each do |element|
  puts element
end

# Another example with numbers
numbers = [1, 2, 3, 4, 5]
puts "\nIterating through numbers array using block:"
numbers.each { |num| puts "Number: #{num}" }