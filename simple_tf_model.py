import tensorflow as tf
import numpy as np
import random
import string

# Generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Define a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', 
              loss='mean_squared_error',
              metrics=['mae'])

# Generate a random filename
random_filename = generate_random_filename()

# Create content for the saved file
model_script_content = f'''import tensorflow as tf
import numpy as np

# This is a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

model.compile(optimizer='adam', 
              loss='mean_squared_error',
              metrics=['mae'])

# The model is ready to be trained with data:
# X = np.random.rand(100, 1).astype(np.float32)
# y = 2 * X + 1 + np.random.randn(100, 1).astype(np.float32) * 0.1
# model.fit(X, y, epochs=10)

# Or you can make predictions once trained:
# prediction = model.predict(np.array([[0.5]]))
'''

with open(random_filename, 'w') as f:
    f.write(model_script_content)

print(f"TensorFlow linear regression model code saved to: {random_filename}")
print("Model architecture:")
model.summary()

# Print information about the randomly generated file
print(f"Randomly generated filename: {random_filename}")