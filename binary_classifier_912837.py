import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This example has an input layer of size 10, two hidden layers of size 50 and 25,
    and an output layer of size 1.
    """
    def __init__(self, input_size=10):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, 50)
        self.fc2 = nn.Linear(50, 25)
        self.fc3 = nn.Linear(25, 1)
        self.dropout = nn.Dropout(0.2)

    def forward(self, x):
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))
        return x

# Example usage:
if __name__ == "__main__":
    model = BinaryClassifier()
    print(model)
    # Example input tensor (batch_size=32, input_features=10)
    example_input = torch.randn(32, 10)
    output = model(example_input)
    print(f"Model output shape: {output.shape}") # Should be [32, 1]