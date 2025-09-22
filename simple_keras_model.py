import tensorflow as tf
from tensorflow import keras
import numpy as np

# Create a simple Keras model with one dense layer
model = keras.Sequential([
    keras.layers.Dense(10, activation='relu', input_shape=(5,)),
    keras.layers.Dense(1, activation='sigmoid')
])

# Compile the model
model.compile(optimizer='adam',
              loss='binary_crossentropy',
              metrics=['accuracy'])

# Display model summary
model.summary()

# Generate some dummy data for demonstration
X_train = np.random.random((1000, 5))
y_train = np.random.randint(2, size=(1000, 1))

# Train the model for a few epochs
model.fit(X_train, y_train, epochs=5, batch_size=32)

# Save the model
model.save('my_model.h5')

print("Model created and saved successfully!")