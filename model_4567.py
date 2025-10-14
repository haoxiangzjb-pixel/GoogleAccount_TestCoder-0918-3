import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size: int, hidden_size: int = 64):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size)
        self.fc3 = nn.Linear(hidden_size, 1)
        self.dropout = nn.Dropout(0.2)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))
        return x

if __name__ == "__main__":
    # Example usage
    input_dim = 10
    model = BinaryClassifier(input_size=input_dim)

    # Create a dummy input batch
    dummy_input = torch.randn(32, input_dim)

    # Get model output
    output = model(dummy_input)
    print(f"Model output shape: {output.shape}")
    print(f"Sample output (first 5): {output.flatten()[:5]}")