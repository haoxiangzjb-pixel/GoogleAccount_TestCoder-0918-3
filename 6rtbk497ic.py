#!/usr/bin/env python3

# Create a list of sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Use a lambda function (similar to a Ruby block) to iterate through the list and print each element
print("Iterating through the list using a lambda function (similar to Ruby blocks):")
list(map(lambda element: print(element), array))

print("\nUsing a for loop with a function call:")
def print_element(element):
    print(element)

for element in array:
    print_element(element)

print("\nUsing enumerate to get both index and element (similar to each_with_index in Ruby):")
for index, element in enumerate(array):
    print(f"{index + 1}. {element}")

print("\nUsing list comprehension with a lambda (another way to simulate Ruby blocks):")
[print(f"Item: {item}") for item in array]