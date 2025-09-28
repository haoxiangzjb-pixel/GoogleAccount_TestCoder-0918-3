import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple feedforward neural network for binary classification.
    """
    def __init__(self, input_size: int, hidden_size: int = 64):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x: torch.Tensor) -> torch.Tensor:
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))
        return x

def generate_random_filename(base_name: str = "model", extension: str = ".py") -> str:
    """Generates a random filename by appending random characters to a base name."""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{base_name}_{random_chars}{extension}"

if __name__ == "__main__":
    # Example: Create a model instance for a problem with 10 input features
    model = BinaryClassifier(input_size=10)
    
    # Print the model architecture
    print("Model Architecture:")
    print(model)
    
    # Example forward pass
    sample_input = torch.randn(1, 10)  # Batch size of 1, 10 features
    output = model(sample_input)
    print(f"\nSample Output (Probability): {output.item():.4f}")
    
    # Generate a random filename and save the model's state dictionary
    random_filename = generate_random_filename()
    torch.save(model.state_dict(), random_filename)
    print(f"\nModel state dictionary saved to '{random_filename}'")
    
    # To save the entire model definition, we would typically save the class definition
    # and the state dict separately, or use a more complex serialization strategy.
    # This script itself is the definition; saving it with a random name is tricky.
    # Let's save the definition as a string in a Python file with a random name.
    definition_code = '''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        self.dropout = nn.Dropout(0.2)

    def forward(self, x):
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))
        return x
'''
    random_py_filename = generate_random_filename(extension=".py")
    with open(random_py_filename, 'w') as f:
        f.write(definition_code)
    
    print(f"Model class definition saved to '{random_py_filename}'")