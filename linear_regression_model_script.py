import tensorflow as tf
import numpy as np

# Generate random data for demonstration
# Features (X) and labels (y) with a known relationship y = 2*X + 1 + noise
np.random.seed(42)  # For reproducible results
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Define the model: A simple linear layer (y = Wx + b)
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model with an optimizer and a loss function
model.compile(optimizer='sgd', loss='mean_squared_error')

# Print a summary of the model's structure
print("Model Summary:")
model.summary()

# Train the model on the generated data
print("\nTraining the model...")
model.fit(X, y, epochs=10, verbose=0)  # Set verbose=0 to reduce output

# Get the learned parameters
W, b = model.layers[0].get_weights()
print(f"\nLearned weight: {W[0][0]:.4f}")
print(f"Learned bias: {b[0]:.4f}")

# Make a prediction on a new sample
new_X = np.array([[0.5]], dtype=np.float32)
predicted_y = model.predict(new_X)
print(f"\nPrediction for X={new_X[0][0]}: y={predicted_y[0][0]:.4f}")

# The true value for y = 2*0.5 + 1 = 2.0
true_y = 2 * new_X[0][0] + 1
print(f"True value for X={new_X[0][0]}: y={true_y:.4f}")