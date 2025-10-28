#!/usr/bin/env ruby



# Define an example array
fruits = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts 'Iterating through array using blocks:'
puts

# Using each block to iterate and print elements
puts 'Using each block:'
fruits.each do |fruit|
  puts "- #{fruit}"
end

puts

# Using map block to transform elements
puts 'Using map block (capitalizing):'
capitalized_fruits = fruits.map { |fruit| fruit.capitalize }
puts capitalized_fruits

puts

# Using select block to filter elements
puts 'Using select block (fruits with more than 5 characters):'
long_name_fruits = fruits.select { |fruit| fruit.length > 5 }
puts long_name_fruits

puts

# Using with_index block to print elements with their index
puts 'Using with_index block:'
fruits.each_with_index do |fruit, index|
  puts "#{index + 1}. #{fruit}"
end

puts

# Using collect block (synonym for map)
puts 'Using collect block (doubling the array by concatenating with itself):'
doubled = fruits.collect { |fruit| [fruit, fruit] }.flatten
puts doubled.first(10) # Print first 10 elements
