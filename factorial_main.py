import random
import string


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


def generate_random_filename(length=10, prefix="factorial_", suffix=".py"):
    """Generates a random filename with a given prefix and suffix."""
    random_chars = ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(length))
    return f"{prefix}{random_chars}{suffix}"


if __name__ == "__main__":
    # Example usage
    num = 5
    print(f"The factorial of {num} is {factorial(num)}")

    # Generate a random filename
    filename = generate_random_filename()

    # Write the function definition to the random file
    with open(filename, 'w') as f:
        f.write('''def factorial(n):
    """Calculates the factorial of a non-negative integer n."""
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result
''')

    print(f"The factorial function has been saved to {filename}")
