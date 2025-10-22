#!/usr/bin/env python3
"""
This file has a .rb extension but contains Python code to demonstrate
concepts similar to Ruby blocks for iterating through arrays and printing elements.
"""

# Create a list (similar to Ruby array) of sample elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Using a for loop (similar to Ruby's each block) to iterate and print elements
print("Using for loop (similar to Ruby's each block):")
for element in array:
    print(element)

print("\nUsing enumerate (similar to Ruby's each_with_index block):")
for index, element in enumerate(array):
    print(f"Index {index}: {element}")

print("\nUsing list comprehension (similar to Ruby's map block) to transform elements:")
# Filter numeric values and square them
numeric_elements = [item for item in array if isinstance(item, (int, float))]
squared_numbers = [num ** 2 for num in numeric_elements]
print(f"Squared numbers: {squared_numbers}")

print("\nUsing list comprehension (similar to Ruby's select block) to filter elements:")
# Filter string elements
string_elements = [item for item in array if isinstance(item, str)]
print(f"String elements: {string_elements}")

# Using lambda functions with map and filter (similar to Ruby blocks)
print("\nUsing map with lambda (similar to Ruby's map block):")
doubled_numbers = list(map(lambda x: x * 2 if isinstance(x, (int, float)) else x, array[:3]))
print(f"Doubled numbers: {doubled_numbers}")

print("\nUsing filter with lambda (similar to Ruby's select block):")
filtered_numbers = list(filter(lambda x: isinstance(x, (int, float)) and x > 3, array))
print(f"Numbers greater than 3: {filtered_numbers}")