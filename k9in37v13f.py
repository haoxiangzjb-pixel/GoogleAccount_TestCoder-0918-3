import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weight = 2.5
true_bias = 0.5
y = true_weight * X + true_bias + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Test the model
test_input = np.array([[1.0], [2.0], [3.0]], dtype=np.float32)
predictions = model.predict(test_input)
print(f"Test predictions: {predictions.flatten()}")

# Print model weights
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}, Learned bias: {bias[0]:.4f}")
print(f"True weight: {true_weight}, True bias: {true_bias}")

# Save the model
model.save('linear_regression_trained_model')
print("Model saved successfully!")