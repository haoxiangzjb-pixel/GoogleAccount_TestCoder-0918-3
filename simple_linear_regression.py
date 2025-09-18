import numpy as np
import matplotlib.pyplot as plt

class SimpleLinearRegression:
    def __init__(self):
        self.weight = 0
        self.bias = 0
    
    def fit(self, X, y, learning_rate=0.01, epochs=1000):
        """
        Train the linear regression model using gradient descent
        """
        n = float(len(X))
        
        # Gradient Descent
        for i in range(epochs):
            # Predict y
            y_pred = self.weight * X + self.bias
            
            # Calculate gradients
            dw = (-2/n) * sum(X * (y - y_pred))
            db = (-2/n) * sum(y - y_pred)
            
            # Update parameters
            self.weight = self.weight - learning_rate * dw
            self.bias = self.bias - learning_rate * db
    
    def predict(self, X):
        """
        Make predictions using the trained model
        """
        return self.weight * X + self.bias

# Generate sample data
np.random.seed(42)
X = np.random.randn(100)
y = 3 * X + 2 + np.random.randn(100) * 0.1  # y = 3x + 2 + noise

# Create and train the model
model = SimpleLinearRegression()
print("Training the linear regression model...")
model.fit(X, y, learning_rate=0.01, epochs=1000)

# Print the final parameters
print(f"Final model parameters:")
print(f"Weight: {model.weight:.4f} (Expected ~3.0)")
print(f"Bias: {model.bias:.4f} (Expected ~2.0)")

# Make predictions
predictions = model.predict(X)

# Calculate mean squared error
mse = np.mean((y - predictions) ** 2)
print(f"Mean Squared Error: {mse:.4f}")

# Plot the results
plt.figure(figsize=(10, 6))
plt.scatter(X, y, color='blue', alpha=0.5, label='Data points')
plt.plot(X, predictions, color='red', label='Regression line')
plt.xlabel('X')
plt.ylabel('y')
plt.title('Simple Linear Regression')
plt.legend()
plt.grid(True)
plt.savefig('linear_regression_plot.png')
plt.close()

print("\nPlot saved as 'linear_regression_plot.png'")