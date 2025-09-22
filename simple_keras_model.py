# This is a representation of a Keras model with one dense layer
# Since TensorFlow is not available, we're just creating a conceptual representation

model_structure = {
    "layers": [
        {
            "type": "Dense",
            "units": 10,
            "activation": "relu",
            "input_shape": "(5,)"
        },
        {
            "type": "Dense",
            "units": 1,
            "activation": "sigmoid"
        }
    ],
    "compiler": {
        "optimizer": "adam",
        "loss": "binary_crossentropy",
        "metrics": ["accuracy"]
    }
}

print("Model structure created:")
print(model_structure)

# Save model structure to a file
import json
with open('model_structure.json', 'w') as f:
    json.dump(model_structure, f)

print("Model structure saved to model_structure.json")