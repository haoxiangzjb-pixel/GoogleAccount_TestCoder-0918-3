import keras
from keras import layers

# Create a simple Sequential model
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,)),  # Example: 784 input units, 10 output units
])

# Print model summary
model.summary()

# Optionally, you can save the model's architecture configuration
# model.save('path_to_my_model.keras')  # Saves the entire model