import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Define the model
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,)),  # Example: 10 neurons, ReLU activation, input size 784
])

# Print model summary
model.summary()

# Optionally compile the model
model.compile(optimizer='adam', loss='sparse_categorical_crossentropy', metrics=['accuracy'])

# Save the model definition as a Python script
model.save('my_keras_model.h5') # Save in Keras native format

print("Model defined, compiled, and saved as 'my_keras_model.h5'")