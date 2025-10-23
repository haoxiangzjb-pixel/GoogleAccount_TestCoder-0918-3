import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow
    """
    # Create synthetic data for linear regression
    # y = 2x + 1 + noise
    X = np.random.randn(1000, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(1000, 1).astype(np.float32)
    
    # Create a simple model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    # Train the model
    print("Training the model...")
    history = model.fit(X, y, epochs=50, verbose=0, validation_split=0.2)
    
    # Print final loss
    print(f"Final training loss: {history.history['loss'][-1]:.4f}")
    print(f"Final validation loss: {history.history['val_loss'][-1]:.4f}")
    
    # Test the model
    test_x = np.array([[0.5], [1.0], [-0.5]], dtype=np.float32)
    predictions = model.predict(test_x)
    print(f"Test predictions: {predictions.flatten()}")
    print(f"Expected (y=2x+1): {[2*x[0]+1 for x in test_x]}")
    
    return model

if __name__ == "__main__":
    print("Building simple linear regression model with TensorFlow...")
    model = create_linear_regression_model()
    print("Model summary:")
    model.summary()
    
    # Save the model
    model.save('linear_regression_trained_model')
    print("Model saved as 'linear_regression_trained_model'")