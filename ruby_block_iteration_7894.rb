#!/usr/bin/env ruby

# Define an array of elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 3.14]

puts "Iterating through array using a block:"
puts "--------------------------------------"

# Using each method with a block to iterate through the array
array.each do |element|
  puts element
end

puts "\nUsing block with array elements (alternative syntax):"
puts "----------------------------------------------------"

# Alternative syntax using {}
array.each { |element| puts "Element: #{element}" }

puts "\nUsing map/reject/select with blocks:"
puts "------------------------------------"

# Using other methods with blocks
squared = [1, 2, 3, 4, 5].map { |x| x ** 2 }
puts "Squared numbers: #{squared}"

even_numbers = [1, 2, 3, 4, 5, 6].select { |x| x.even? }
puts "Even numbers: #{even_numbers}"

filtered = [1, 2, 3, 4, 5, 6].reject { |x| x > 4 }
puts "Numbers not greater than 4: #{filtered}"