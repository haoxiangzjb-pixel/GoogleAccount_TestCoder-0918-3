import math

def factorial(n):
    """
    Calculates the factorial of a non-negative integer n.

    Args:
        n: A non-negative integer.

    Returns:
        The factorial of n (n!), which is the product of all positive integers less than or equal to n.
        For n=0, it returns 1 by definition.
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")
    # Using the math.prod function (available from Python 3.8) is more efficient than a loop
    # but for maximum compatibility, we'll use the math.factorial function directly.
    return math.factorial(n)

# Example usage:
# print(factorial(5))  # Output: 120
# print(factorial(0))  # Output: 1