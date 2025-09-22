import numpy as np

def matrix_multiplication_example():
    # Create two random matrices
    A = np.random.rand(3, 4)
    B = np.random.rand(4, 3)
    
    # Perform matrix multiplication
    C = np.dot(A, B)
    
    # Print the matrices and result
    print("Matrix A (3x4):")
    print(A)
    print("\nMatrix B (4x3):")
    print(B)
    print("\nMatrix multiplication result C = A @ B (3x3):")
    print(C)
    
    # Alternative way to perform matrix multiplication
    D = A @ B
    print("\nUsing @ operator:")
    print(D)
    
    # Verify both methods give the same result
    print("\nBoth methods give the same result:", np.allclose(C, D))

if __name__ == "__main__":
    matrix_multiplication_example()