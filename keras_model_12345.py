import keras

# Create a simple Sequential model
model = keras.Sequential([
    keras.layers.Dense(10, activation='relu', input_shape=(5,))  # Example: 5 input features, 10 neurons in the dense layer
])

# The model is defined and can be used or saved as needed.
print("Keras model with one dense layer defined successfully!")
print(model.summary())