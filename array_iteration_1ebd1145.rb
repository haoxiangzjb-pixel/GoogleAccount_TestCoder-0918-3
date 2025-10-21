#!/usr/bin/env ruby

# Ruby script demonstrating array iteration using blocks

# Define an array of sample elements
fruits = ["apple", "banana", "orange", "grape", "kiwi"]

puts "Iterating through array using each block:"
fruits.each do |fruit|
  puts fruit
end

puts "\nIterating using each_with_index block:"
fruits.each_with_index do |fruit, index|
  puts "#{index + 1}. #{fruit}"
end

puts "\nUsing map block to transform elements:"
capitalized_fruits = fruits.map do |fruit|
  fruit.capitalize
end
puts capitalized_fruits.join(", ")

puts "\nUsing select block to filter elements:"
long_name_fruits = fruits.select do |fruit|
  fruit.length > 5
end
puts "Fruits with names longer than 5 characters: #{long_name_fruits.join(", ")}"

puts "\nUsing a custom block with yield:"
def process_array(array)
  array.each do |element|
    yield(element) if block_given?
  end
end

process_array(fruits) do |fruit|
  puts "Processing: #{fruit.upcase}"
end