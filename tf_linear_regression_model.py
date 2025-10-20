import tensorflow as tf
import numpy as np
import random
import string

# Generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Create synthetic data for linear regression
X = np.random.rand(100, 1).astype(np.float32)
y = 3.5 * X + 2.0 + np.random.randn(100, 1).astype(np.float32) * 0.1  # y = 3.5x + 2 + noise

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', 
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=10, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Save the model to a randomly named .py file
random_filename = generate_random_filename()

# Create content for the saved file
model_script_content = f'''import tensorflow as tf
import numpy as np

# This is a saved linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

model.compile(optimizer='sgd', 
              loss='mean_squared_error',
              metrics=['mae'])

# Example usage:
# X_sample = np.array([[0.5]], dtype=np.float32)
# prediction = model.predict(X_sample)
# print(f"Input: {{X_sample[0][0]}}, Prediction: {{prediction[0][0]:.4f}}")
'''

with open(random_filename, 'w') as f:
    f.write(model_script_content)

print(f"Linear regression model code saved to: {random_filename}")
print(f"Model summary:")
model.summary()