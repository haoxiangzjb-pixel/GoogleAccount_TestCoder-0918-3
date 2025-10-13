import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple feedforward neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.5):
        """
        Initializes the layers of the neural network.

        Args:
            input_size (int): The number of input features.
            hidden_size1 (int): Number of neurons in the first hidden layer. Default is 64.
            hidden_size2 (int): Number of neurons in the second hidden layer. Default is 32.
            dropout_rate (float): Dropout rate for regularization. Default is 0.5.
        """
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        self.dropout = nn.Dropout(dropout_rate)

    def forward(self, x):
        """
        Defines the forward pass of the neural network.

        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size).

        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with raw logits.
        """
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = self.fc3(x)  # Raw logits, apply sigmoid for probability
        return x

# Example usage:
if __name__ == "__main__":
    # Define a model instance
    model = BinaryClassifier(input_size=10)

    # Create a dummy input batch (batch_size=32, features=10)
    dummy_input = torch.randn(32, 10)

    # Perform a forward pass
    output = model(dummy_input)
    print(f"Output shape: {output.shape}") # Should be [32, 1]

    # Save the initialized model's state dictionary
    torch.save(model.state_dict(), "binary_classifier_model.pth")
    print("Model state dictionary saved to 'binary_classifier_model.pth'")
