import tensorflow as tf
import numpy as np

# Generate dummy data for training
# Features (X) and target (y) with a linear relationship y = 2*X + 1 plus some noise
X_train = np.random.randn(1000, 1).astype(np.float32)
y_train = 2 * X_train + 1 + 0.1 * np.random.randn(1000, 1).astype(np.float32)

# Define the model using Keras Sequential API
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))  # Single output, single input feature
])

# Compile the model with an optimizer and loss function
model.compile(optimizer='sgd', loss='mean_squared_error')

# Print model summary
model.summary()

# Train the model
print("Training the model...")
model.fit(X_train, y_train, epochs=10, verbose=1)

# Save the trained model (optional)
model.save('linear_regression_model.h5')

print("Model saved successfully.")