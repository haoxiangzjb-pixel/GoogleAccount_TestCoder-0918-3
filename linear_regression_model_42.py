import tensorflow as tf
import numpy as np

# Generate sample data for linear regression
# y = 3*x + 2 + noise
np.random.seed(42)
x_data = np.random.randn(1000).astype(np.float32)
noise = np.random.normal(0, 0.1, 1000).astype(np.float32)
y_data = 3 * x_data + 2 + noise

# Create TensorFlow dataset
dataset = tf.data.Dataset.from_tensor_slices((x_data, y_data))
dataset = dataset.shuffle(buffer_size=100).batch(32)

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mean_absolute_error']
)

# Display model architecture
model.summary()

# Train the model
history = model.fit(dataset, epochs=100, verbose=1)

# Evaluate the model
loss, mae = model.evaluate(dataset, verbose=0)
print(f"\nFinal Loss: {loss:.4f}")
print(f"Mean Absolute Error: {mae:.4f}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned Weight: {weights[0][0]:.4f}")
print(f"Learned Bias: {bias[0]:.4f}")
print(f"True Weight: 3.0")
print(f"True Bias: 2.0")

# Save the model
model.save('linear_regression_model.h5')
print("\nModel saved as 'linear_regression_model.h5'")