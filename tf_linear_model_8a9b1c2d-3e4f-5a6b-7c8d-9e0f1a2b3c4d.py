import tensorflow as tf
import numpy as np

# Generate some dummy data for demonstration
# Features (X) and labels (y) with a linear relationship y = 2*X + 1 + noise
X_data = np.random.rand(100, 1).astype(np.float32)
y_data = 2 * X_data + 1 + 0.01 * np.random.randn(100, 1).astype(np.float32)

# Define the model using tf.keras.Sequential for a simple linear layer
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model with an optimizer and loss function
model.compile(optimizer='sgd', loss='mean_squared_error')

# Print a summary of the model
print("Model Summary:")
model.summary()

# Train the model on the dummy data
print("\nTraining the model...")
model.fit(X_data, y_data, epochs=50, verbose=0)

# Print the learned weights (slope and bias)
weights, bias = model.layers[0].get_weights()
print(f"\nLearned slope (weight): {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")

# Make a prediction with the trained model
sample_input = np.array([[0.5]], dtype=np.float32)
prediction = model.predict(sample_input)
print(f"\nPrediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")
print(f"Expected value (2*x + 1): {2 * sample_input[0][0] + 1:.4f}")