import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

print("Building a simple linear regression model...")

# Generate sample data
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)  # y = 2x + 1 + noise

# Define the model using Sequential API
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='sgd',  # Stochastic Gradient Descent
    loss='mean_squared_error',
    metrics=['mae']  # Mean Absolute Error
)

# Display model architecture
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Weight: {weights[0][0]:.3f}")
print(f"Bias: {bias[0]:.3f}")
print(f"True parameters: Weight=2.0, Bias=1.0")

# Make predictions
predictions = model.predict(X)

# Plot the results
plt.figure(figsize=(12, 4))

# Plot training history
plt.subplot(1, 2, 1)
plt.plot(history.history['loss'])
plt.title('Model Loss')
plt.xlabel('Epoch')
plt.ylabel('Loss')

# Plot data and predictions
plt.subplot(1, 2, 2)
plt.scatter(X, y, alpha=0.5, label='Data')
plt.scatter(X, predictions, alpha=0.5, label='Predictions', color='red')
plt.title('Linear Regression Results')
plt.xlabel('X')
plt.ylabel('y')
plt.legend()

plt.tight_layout()
plt.show()

print("\nModel training completed successfully!")
print(f"Final loss: {history.history['loss'][-1]:.4f}")