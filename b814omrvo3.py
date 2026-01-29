import tensorflow as tf
import numpy as np

# Generate sample data for linear regression: y = 2x + 1 + noise
np.random.seed(42)
X_train = np.random.randn(100, 1).astype(np.float32) * 2
y_train = 2 * X_train + 1 + np.random.randn(100, 1).astype(np.float32) * 0.5

# Build the model using functional API to avoid tf.data issues
inputs = tf.keras.Input(shape=(1,))
outputs = tf.keras.layers.Dense(1)(inputs)
model = tf.keras.Model(inputs=inputs, outputs=outputs)

# Compile the model
model.compile(optimizer='sgd', loss='mse', metrics=['mae'])

# Train the model
print("Training linear regression model...")
# Convert to tf.data.Dataset to avoid issues
dataset = tf.data.Dataset.from_tensor_slices((X_train, y_train)).batch(32)
history = model.fit(dataset, epochs=50, verbose=1)

# Evaluate the model
loss, mae = model.evaluate(dataset, verbose=0)
print(f"Final MSE: {loss:.4f}")
print(f"Final MAE: {mae:.4f}")

# Make predictions
X_test = np.array([[0], [1], [2], [3]], dtype=np.float32)
predictions = model.predict(X_test, verbose=0)
print("\nPredictions:")
for x, y in zip(X_test, predictions):
    print(f"  x={x[0]:.1f}, predicted y={y[0]:.4f}")

# Save the model
model.save('linear_regression_model.h5')
print("\nModel saved to 'linear_regression_model.h5'")
