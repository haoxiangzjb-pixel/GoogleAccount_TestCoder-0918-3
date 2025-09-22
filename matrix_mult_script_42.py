import numpy as np

def matrix_multiply_demo():
    # Create two random matrices
    matrix_a = np.random.rand(3, 3)
    matrix_b = np.random.rand(3, 3)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    # Display the results
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    print("\nResult of A × B:")
    print(result)
    
    # Demonstrate another way to perform matrix multiplication
    # Using the @ operator (Python 3.5+)
    result2 = matrix_a @ matrix_b
    print("\nResult using @ operator:")
    print(result2)
    
    # Verify both methods produce the same result
    print("\nBoth methods produce the same result:", np.allclose(result, result2))

if __name__ == "__main__":
    matrix_multiply_demo()