import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple Keras model with one dense layer
# Using the functional API approach
inputs = keras.Input(shape=(5,))  # Input layer with shape (5,)
outputs = layers.Dense(10, activation='relu')(inputs)  # Dense layer with 10 neurons
model = keras.Model(inputs=inputs, outputs=outputs)  # Create model

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['accuracy'])

# Print model information
print("Model created successfully!")
print(f"Model input shape: {model.input_shape}")
print(f"Model output shape: {model.output_shape}")
print(f"Number of parameters: {model.count_params()}")

# Show the model configuration
print("\nModel configuration:")
config = model.get_config()
print(config)

print("\nModel created with one dense layer as requested!")