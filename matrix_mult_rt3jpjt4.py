import numpy as np

def main():
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)
    matrix_b = np.random.rand(4, 2)
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of matrix multiplication (A * B), shape:", result.shape)
    print(result)
    
    # Additional example with specific values
    print("\n" + "="*50)
    print("Another example with specific matrices:")
    
    # Define specific matrices
    mat1 = np.array([[1, 2], [3, 4]])
    mat2 = np.array([[5, 6], [7, 8]])
    
    print("Matrix 1:")
    print(mat1)
    print("\nMatrix 2:")
    print(mat2)
    
    result2 = np.dot(mat1, mat2)
    print("\nResult of multiplication:")
    print(result2)

if __name__ == "__main__":
    main()