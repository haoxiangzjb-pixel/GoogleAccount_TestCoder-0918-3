import keras
from keras import layers
import numpy as np

# Define the model
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # Example: 5 input features, 10 neurons in the dense layer
])

# Compile the model (optional for just saving the architecture)
model.compile(optimizer='adam', loss='mse')

# Print the model summary
model.summary()

# Save the model (architecture, weights, and optimizer state)
model.save('my_keras_model.h5')

print("Model saved successfully as 'my_keras_model.h5'")