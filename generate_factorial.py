import random
import string

def generate_random_filename(ext="py", length=10):
    """Generates a random filename with a given extension."""
    letters = string.ascii_lowercase
    random_part = ''.join(random.choice(letters) for _ in range(length))
    return f"{random_part}.{ext}"

def factorial(n):
    """Calculate the factorial of a non-negative integer n."""
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

if __name__ == "__main__":
    # Generate a random filename
    filename = generate_random_filename()
    print(f"Saving factorial function to {filename}...")

    # Write the function definition to the file
    with open(filename, 'w') as f:
        f.write("def factorial(n):\n")
        f.write('    """Calculate the factorial of a non-negative integer n."""\n')
        f.write("    if n < 0:\n")
        f.write("        raise ValueError(\"Factorial is not defined for negative numbers.\")\n")
        f.write("    if n == 0 or n == 1:\n")
        f.write("        return 1\n")
        f.write("    result = 1\n")
        f.write("    for i in range(2, n + 1):\n")
        f.write("        result *= i\n")
        f.write("    return result\n")

    print(f"Function saved successfully to {filename}.")
