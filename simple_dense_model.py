# Simple neural network structure representation
# This is a conceptual representation without requiring TensorFlow

class SimpleDenseModel:
    def __init__(self):
        self.layers = [
            {"type": "Dense", "units": 10, "activation": "relu", "input_shape": (5,)},
            {"type": "Dense", "units": 1, "activation": "sigmoid"}
        ]
    
    def describe(self):
        print("Model Architecture:")
        for i, layer in enumerate(self.layers):
            print(f"  Layer {i+1}: {layer['type']} - Units: {layer['units']}, Activation: {layer['activation']}")

# Create and describe the model
model = SimpleDenseModel()
model.describe()

print("\\nThis represents a Keras model with one dense layer (plus an output layer).")