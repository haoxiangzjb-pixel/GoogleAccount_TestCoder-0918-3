import os
os.environ['TF_ENABLE_ONEDNN_OPTS'] = '0'

import tensorflow as tf
import numpy as np

# Configure TensorFlow to use fewer threads
tf.config.threading.set_inter_op_parallelism_threads(1)
tf.config.threading.set_intra_op_parallelism_threads(1)

print("TensorFlow version:", tf.__version__)
print("NumPy version:", np.__version__)

# Generate some sample data for linear regression
# y = 2*x + 1 + noise
np.random.seed(42)
X = np.random.randn(50, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(50, 1).astype(np.float32)

print("\nSample data:")
print("X shape:", X.shape)
print("y shape:", y.shape)
print("First 5 X values:", X[:5].flatten())
print("First 5 y values:", y[:5].flatten())

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=[1])
])

# Compile the model
model.compile(
    optimizer=tf.keras.optimizers.SGD(learning_rate=0.01),
    loss='mean_squared_error'
)

print("\nModel Summary:")
model.summary()

# Train the model with fewer epochs to reduce computation time
print("\nTraining the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Evaluate the model
print("\nModel Evaluation:")
loss = model.evaluate(X, y, verbose=0)
print(f"Loss: {loss}")

# Show final weights and bias
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Weight (slope): {weights[0][0]:.4f} (Expected: 2.0)")
print(f"Bias (intercept): {bias[0]:.4f} (Expected: 1.0)")

# Make a few predictions
print("\nSample Predictions:")
test_X = np.array([[0.0], [1.0], [2.0]], dtype=np.float32)
predictions = model.predict(test_X, verbose=0)
for i in range(len(test_X)):
    print(f"Input: {test_X[i][0]}, Prediction: {predictions[i][0]:.4f}")

print("\nScript completed successfully!")