import tensorflow as tf
from tensorflow import keras

# Create a simple Sequential model with one Dense layer
model = keras.Sequential([
    keras.layers.Dense(1, activation='linear', input_shape=(1,))  # Single output, linear activation, single input
])

# The model is now created. You can compile, train, or save it as needed.
# For example:
# model.compile(optimizer='adam', loss='mse')
# model.save('my_model.h5')

print("Keras model with one dense layer created successfully!")
print(model.summary())