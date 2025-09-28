import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Define the model
model = keras.Sequential([
    layers.Dense(1, input_shape=(1,), activation='linear')  # Single dense layer
])

# Print model summary
model.summary()

# Optionally, compile the model
model.compile(optimizer='adam', loss='mean_squared_error')

print("Model 'keras_model_7y2k9' created and compiled successfully.")