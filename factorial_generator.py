import inspect
import math
import os
import random
import string

def calculate_factorial(n):
    """
    Calculates the factorial of a non-negative integer n.

    Args:
        n (int): A non-negative integer.

    Returns:
        int: The factorial of n.

    Raises:
        ValueError: If n is negative.
        TypeError: If n is not an integer.
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer.")
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")
    return math.prod(range(1, n + 1))

# Generate a random filename
random_filename = "factorial_func_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"

# Write the function to the randomly named file
with open(random_filename, 'w') as f:
    f.write('# A function to calculate factorial\n\n')
    f.write(inspect.getsource(calculate_factorial))

print(f"Function saved to {random_filename}")
