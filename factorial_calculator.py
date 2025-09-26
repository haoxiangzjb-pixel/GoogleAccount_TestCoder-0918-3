import math
import random
import string
import inspect

def factorial(n):
    """Calculates the factorial of a non-negative integer n."""
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

# Generate a random filename
random_filename = "factorial_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"

# Write the function definition to the random file
with open(random_filename, 'w') as f:
    f.write("# This file was randomly generated\n\n")
    f.write(inspect.getsource(factorial))

print(f"The factorial function has been saved to {random_filename}")

if __name__ == "__main__":
    # Example usage
    try:
        num = 5
        print(f"The factorial of {num} is {factorial(num)}")
    except ValueError as e:
        print(e)
