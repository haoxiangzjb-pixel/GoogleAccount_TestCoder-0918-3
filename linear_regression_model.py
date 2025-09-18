import os
os.environ['TF_ENABLE_ONEDNN_OPTS'] = '0'

import tensorflow as tf
import numpy as np

# Fix for thread creation issue
tf.config.threading.set_inter_op_parallelism_threads(1)
tf.config.threading.set_intra_op_parallelism_threads(1)

# Generate some sample data
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create TensorFlow model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=[1])
])

# Compile the model
model.compile(
    optimizer='sgd',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Evaluate the model
print("\nModel Evaluation:")
loss, mae = model.evaluate(X, y, verbose=0)
print(f"Loss: {loss}, MAE: {mae}")

# Make predictions
print("\nSample Predictions:")
predictions = model.predict(X[:5])
for i in range(5):
    print(f"Input: {X[i][0]:.2f}, Prediction: {predictions[i][0]:.2f}, Actual: {y[i][0]:.2f}")

# Save the model
model.save('linear_regression_tf_model.h5')
print("\nModel saved as 'linear_regression_tf_model.h5'")