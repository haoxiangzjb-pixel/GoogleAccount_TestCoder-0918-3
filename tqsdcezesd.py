#!/usr/bin/env python3

# Define an array (list) of elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

print("Using for loop to iterate through array:")
for element in array:
    print(element)

print("\nUsing enumerate to get index and value:")
for index, element in enumerate(array):
    print(f"{index}: {element}")

print("\nUsing list comprehension to transform elements:")
capitalized = [element.capitalize() for element in array]
print(', '.join(capitalized))

print("\nUsing filter to select elements with length > 5:")
long_names = [element for element in array if len(element) > 5]
print(f"Elements with length > 5: {', '.join(long_names)}")

print("\nUsing map function to transform elements:")
def capitalize_element(element):
    return element.capitalize()

capitalized_with_map = list(map(capitalize_element, array))
print(', '.join(capitalized_with_map))