import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple Sequential model
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,)),  # Example: 5 input features, 10 units in the dense layer
    layers.Dense(1, activation='sigmoid')  # Example: Single output for binary classification
])

# Compile the model
model.compile(optimizer='adam',
              loss='binary_crossentropy',
              metrics=['accuracy'])

# Print model summary
model.summary()

# Save the model (architecture, weights, and optimizer state)
model.save('my_model.h5')

print("Model saved successfully as 'my_model.h5'")