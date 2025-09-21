import random
import string

def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
        
    Returns:
        int: The factorial of n
        
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    
    result = 1
    for i in range(2, n + 1):
        result *= i
    
    return result

def save_factorial_function():
    """Save the factorial function to a randomly named Python file."""
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase, k=10)) + '.py'
    
    # Content to write to the file
    content = '''
def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
        
    Returns:
        int: The factorial of n
        
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    
    result = 1
    for i in range(2, n + 1):
        result *= i
    
    return result

# Example usage
if __name__ == "__main__":
    number = 5
    print(f"The factorial of {number} is {factorial(number)}")
'''
    
    # Write to the file
    with open(random_filename, 'w') as f:
        f.write(content.strip())
    
    print(f"Function saved to {random_filename}")
    return random_filename

# Execute the function to create the file
if __name__ == "__main__":
    filename = save_factorial_function()
    print(f"Created file: {filename}")