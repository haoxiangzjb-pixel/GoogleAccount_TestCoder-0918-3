import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple feedforward neural network for binary classification.
    It consists of an input layer, two hidden layers, and an output layer.
    ReLU activation is used for hidden layers, and Sigmoid for the output.
    """
    def __init__(self, input_size: int, hidden1_size: int = 64, hidden2_size: int = 32):
        """
        Initializes the layers of the neural network.

        Args:
            input_size (int): The number of input features.
            hidden1_size (int, optional): The size of the first hidden layer. Defaults to 64.
            hidden2_size (int, optional): The size of the second hidden layer. Defaults to 32.
        """
        super(BinaryClassifier, self).__init__()
        # First hidden layer
        self.fc1 = nn.Linear(input_size, hidden1_size)
        # Second hidden layer
        self.fc2 = nn.Linear(hidden1_size, hidden2_size)
        # Output layer for binary classification (1 output unit)
        self.output = nn.Linear(hidden2_size, 1)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        """
        Defines the forward pass of the neural network.

        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size).

        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1), representing
                          the probability of belonging to the positive class.
        """
        # Apply ReLU activation after the first linear transformation
        x = F.relu(self.fc1(x))
        # Apply ReLU activation after the second linear transformation
        x = F.relu(self.fc2(x))
        # Apply sigmoid activation to the output of the final linear layer
        x = torch.sigmoid(self.output(x))
        return x

# Example usage:
if __name__ == "__main__":
    # Define a model instance with 10 input features
    model = BinaryClassifier(input_size=10)

    # Create a dummy input batch of 5 samples, each with 10 features
    dummy_input = torch.randn(5, 10)

    # Perform a forward pass
    output = model(dummy_input)

    # Print the model architecture and the shape of the output
    print("Model Architecture:")
    print(model)
    print(f"\nInput shape: {dummy_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output probabilities: {output.squeeze()}")