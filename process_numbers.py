import random
import string

def process_numbers(numbers):
    """Process a list of numbers and return a formatted string with results."""
    sum_val = sum(numbers)
    average = sum_val / len(numbers)
    max_val = max(numbers)
    min_val = min(numbers)
    squared = [x * x for x in numbers]
    evens = [x for x in numbers if x % 2 == 0]
    
    result = f"""Original list: {numbers}
Sum: {sum_val}
Average: {average:.2f}
Max: {max_val}
Min: {min_val}
Squared values: {squared}
Even numbers: {evens}
"""
    return result

def get_random_filename(extension):
    """Generate a random filename with the given extension."""
    chars = string.ascii_letters + string.digits
    filename = ''.join(random.choice(chars) for _ in range(10))
    return f"{filename}{extension}"

# Main execution
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
processed_data = process_numbers(numbers)

# Save to a file with random name
random_filename = get_random_filename(".txt")
with open(random_filename, 'w') as f:
    f.write(processed_data)

print(f"Processed data saved to: {random_filename}")
print(processed_data)