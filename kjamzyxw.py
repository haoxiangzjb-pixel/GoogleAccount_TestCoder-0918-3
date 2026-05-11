import torch
import torch.nn as nn


class BinaryClassifier(nn.Module):
    """
    A simple feedforward neural network for binary classification.
    
    Architecture:
        Input -> Hidden Layer 1 (ReLU) -> Hidden Layer 2 (ReLU) -> Output (Sigmoid)
    """
    
    def __init__(self, input_size, hidden1_size=64, hidden2_size=32):
        super(BinaryClassifier, self).__init__()
        
        self.network = nn.Sequential(
            nn.Linear(input_size, hidden1_size),
            nn.ReLU(),
            nn.Linear(hidden1_size, hidden2_size),
            nn.ReLU(),
            nn.Linear(hidden2_size, 1),
            nn.Sigmoid()
        )
    
    def forward(self, x):
        return self.network(x)


if __name__ == "__main__":
    # Example usage
    input_size = 10
    model = BinaryClassifier(input_size)
    print(f"Model architecture:\n{model}")
    
    # Dummy input for testing
    dummy_input = torch.randn(4, input_size)  # batch_size=4
    output = model(dummy_input)
    print(f"\nInput shape: {dummy_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output probabilities: {output.squeeze()}")
