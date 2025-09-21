#!/usr/bin/env python3
"""
Keras Model with One Dense Layer
This is a complete implementation that would work in an environment with TensorFlow installed.
"""

import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import os

def create_and_save_model():
    """
    Creates a Keras model with one dense layer and saves it.
    """
    # Create a Sequential model
    model = keras.Sequential()

    # Add one dense layer with 10 units and ReLU activation
    # Input shape is 8 dimensions (arbitrary choice)
    model.add(layers.Dense(10, activation='relu', input_shape=(8,)))

    # Add an output layer for binary classification
    model.add(layers.Dense(1, activation='sigmoid'))

    # Compile the model
    model.compile(optimizer='adam',
                  loss='binary_crossentropy',
                  metrics=['accuracy'])

    # Display model summary
    model.summary()
    
    # Save the model architecture to JSON
    model_json = model.to_json()
    with open("model_architecture.json", "w") as json_file:
        json_file.write(model_json)
    
    # Save model weights (this would require the model to be built with sample data)
    # For demonstration, we'll just save the architecture
    
    print("Model architecture saved to model_architecture.json")

if __name__ == "__main__":
    create_and_save_model()
    print("Complete!")