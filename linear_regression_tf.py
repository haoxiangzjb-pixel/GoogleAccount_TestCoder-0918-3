import numpy as np
import matplotlib.pyplot as plt

# Generate synthetic data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)  # y = 2x + 1 + noise

# Simple linear regression using least squares
# Add a column of ones for the bias term
X_with_bias = np.hstack([np.ones((X.shape[0], 1)), X])

# Calculate weights using the normal equation: w = (X^T * X)^(-1) * X^T * y
weights = np.linalg.inv(X_with_bias.T @ X_with_bias) @ X_with_bias.T @ y
bias, weight = weights[0][0], weights[1][0]

print(f"Learned Weight: {weight:.4f}, Learned Bias: {bias:.4f}")

# Plot the results
plt.scatter(X, y, label='Data')
plt.plot(X, weight * X + bias, color='red', label='Fitted Line')
plt.legend()
plt.xlabel('X')
plt.ylabel('y')
plt.title('Linear Regression with NumPy')
plt.savefig('linear_regression_plot.png')
print("Plot saved as 'linear_regression_plot.png'")