import os
# Set environment variables to minimize TensorFlow's resource usage
os.environ['TF_ENABLE_ONEDNN_OPTS'] = '0'
os.environ['TF_CPP_MIN_LOG_LEVEL'] = '2'  # Reduce logging

import tensorflow as tf
# Disable GPU and set memory growth
tf.config.set_visible_devices([], 'GPU')
tf.config.experimental.set_memory_growth = lambda x, y: None

import numpy as np

print("TensorFlow version:", tf.__version__)

# Simple data generation
X = np.array([1.0, 2.0, 3.0, 4.0, 5.0], dtype=np.float32)
y = np.array([3.0, 5.0, 7.0, 9.0, 11.0], dtype=np.float32)  # y = 2*x + 1

# Create a simple model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=[1])
])

# Compile with simple optimizer
model.compile(optimizer='sgd', loss='mean_squared_error')

print("\nModel Summary:")
model.summary()

# Train for just a few epochs
print("\nTraining model...")
model.fit(X, y, epochs=10, verbose=1)

# Evaluate
loss = model.evaluate(X, y, verbose=0)
print(f"\nFinal loss: {loss}")

# Get learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Weight (slope): {weights[0][0]:.4f}")
print(f"Bias (intercept): {bias[0]:.4f}")

# Make predictions
predictions = model.predict([6.0, 7.0], verbose=0)
print(f"\nPredictions:")
print(f"Input: 6.0 -> Prediction: {predictions[0][0]:.4f}")
print(f"Input: 7.0 -> Prediction: {predictions[1][0]:.4f}")

print("\nLinear regression model completed successfully!")