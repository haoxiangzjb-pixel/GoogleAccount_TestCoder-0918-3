import numpy as np
from scipy import stats
import matplotlib.pyplot as plt

# Generate some sample data
np.random.seed(42)
X = np.random.randn(100, 1)
y = 2 * X.flatten() + 1 + 0.1 * np.random.randn(100)

# Perform linear regression using scipy
slope, intercept, r_value, p_value, std_err = stats.linregress(X.flatten(), y)

# Print results
print("Linear Regression Results:")
print(f"Slope (weight): {slope:.4f}")
print(f"Intercept (bias): {intercept:.4f}")
print(f"R-squared: {r_value**2:.4f}")
print(f"P-value: {p_value:.4f}")
print(f"Standard error: {std_err:.4f}")

# Save model parameters to a file
np.savez('linear_regression_model.npz', slope=slope, intercept=intercept)
print("\nModel parameters saved to 'linear_regression_model.npz'")

# Plot the data and regression line
plt.figure(figsize=(10, 6))
plt.scatter(X, y, alpha=0.6, label='Data points')
plt.plot(X, slope * X + intercept, 'r-', label=f'Fitted line: y = {slope:.2f}x + {intercept:.2f}')
plt.xlabel('X')
plt.ylabel('y')
plt.legend()
plt.title('Linear Regression')
plt.grid(True)
plt.savefig('linear_regression_plot.png')
print("Plot saved as 'linear_regression_plot.png'")