import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple feedforward neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        self.dropout = nn.Dropout(dropout_rate)
        self.relu = nn.ReLU()

    def forward(self, x):
        x = self.relu(self.fc1(x))
        x = self.dropout(x)
        x = self.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))  # Sigmoid for binary output probability
        return x

# Example usage:
if __name__ == "__main__":
    # Define a model instance (e.g., for 10 features)
    model = BinaryClassifier(input_size=10)
    
    # Print the model architecture
    print(model)
    
    # Create a dummy input batch (batch_size=5, features=10)
    dummy_input = torch.randn(5, 10)
    
    # Perform a forward pass
    output = model(dummy_input)
    print(f"Output shape: {output.shape}")
    print(f"Output values (probabilities): {output.squeeze()}")