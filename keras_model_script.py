import keras

# Create a simple Keras model with one dense layer
model = keras.Sequential([
    keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error')

# Print the model summary
model.summary()

# Save the model
model.save('random_model_file_12345.keras')