import tensorflow as tf
import numpy as np

# Generate dummy data
X = np.random.randn(100, 1).astype(np.float32)
y = 3 * X.squeeze() + 2 + np.random.randn(100).astype(np.float32) * 0.1

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=[1])
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
model.fit(X, y, epochs=100, verbose=0)

# Print final weights
final_weights = model.get_weights()
print("Final Weights:", final_weights)