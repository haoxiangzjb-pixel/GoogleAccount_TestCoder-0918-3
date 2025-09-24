import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple feedforward neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.5):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)
        self.dropout = nn.Dropout(dropout_rate)
        self.sigmoid = nn.Sigmoid()

    def forward(self, x):
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = self.fc3(x)
        x = self.sigmoid(x)
        return x

if __name__ == "__main__":
    # Example usage:
    # Define a model with input size of 10 features
    model = BinaryClassifier(input_size=10)

    # Create a dummy input tensor (batch_size=5, features=10)
    dummy_input = torch.randn(5, 10)

    # Perform a forward pass
    output = model(dummy_input)
    print(f"Model output shape: {output.shape}") # Should be [5, 1]
    print(f"Model output probabilities: {output.squeeze().tolist()}")