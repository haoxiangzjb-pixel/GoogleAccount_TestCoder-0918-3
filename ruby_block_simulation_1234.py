#!/usr/bin/env python3

"""
This Python script simulates the requested Ruby block functionality.
It demonstrates using functions and lambdas (similar to blocks in Ruby) 
to iterate through arrays and print elements.
"""

# Define an array of elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 3.14]

print("Iterating through array using a function (similar to Ruby blocks):")
print("--------------------------------------------------------------")

# Using a function to simulate Ruby's each block
def print_element(element):
    print(element)

# Using map to simulate iteration with a function
for element in array:
    print_element(element)

print("\nUsing lambda function (similar to Ruby blocks):")
print("-----------------------------------------------")

# Using lambda (similar to Ruby blocks)
for element in array:
    (lambda x: print(x))(element)

print("\nUsing list comprehension with lambda (similar to Ruby blocks):")
print("-------------------------------------------------------------")

# Using list comprehension with lambda to simulate Ruby's map with blocks
squared = [(lambda x: x ** 2)(x) for x in [1, 2, 3, 4, 5]]
print(f"Squared numbers: {squared}")

# Using filter to simulate Ruby's select with blocks
even_numbers = list(filter(lambda x: x % 2 == 0, [1, 2, 3, 4, 5, 6]))
print(f"Even numbers: {even_numbers}")

# Using filter to simulate Ruby's reject with blocks
filtered = list(filter(lambda x: x <= 4, [1, 2, 3, 4, 5, 6]))
print(f"Numbers not greater than 4: {filtered}")

print("\nSimulating Ruby's each with block using Python:")
print("------------------------------------------------")

# Defining a function that takes an array and a function (similar to Ruby's each with block)
def each_with_function(arr, func):
    for element in arr:
        func(element)

# Using the function with a lambda (similar to Ruby block)
each_with_function(array, lambda element: print(f"Element: {element}"))

# Using the function with a regular function
def custom_print(element):
    print(f"Processing: {element}")

each_with_function(array, custom_print)