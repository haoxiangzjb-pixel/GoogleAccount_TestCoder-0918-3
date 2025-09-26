import tensorflow as tf
import numpy as np

# Generate some dummy data for demonstration
# y = 2 * x + 1 + noise
np.random.seed(42)
X_data = np.random.rand(100, 1).astype(np.float32)
y_data = 2 * X_data + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
model.fit(X_data, y_data, epochs=100, verbose=0)

print("Model training completed.")
print("Model weights (slope, intercept):", model.get_weights())

# Example prediction
sample_input = np.array([[0.5]], dtype=np.float32)
prediction = model.predict(sample_input)
print(f"Prediction for input {sample_input[0][0]}: {prediction[0][0]}")
