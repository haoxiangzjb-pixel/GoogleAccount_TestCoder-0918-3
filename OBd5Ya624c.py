try:
    import torch
    import torch.nn as nn
    import torch.nn.functional as F
    PYTORCH_AVAILABLE = True
except ImportError:
    print("PyTorch not available, but showing the model structure.")
    # Mock the PyTorch modules for demonstration
    class MockModule:
        pass
    
    class MockTorch:
        def __init__(self):
            self.nn = MockNN()
            
    class MockNN:
        def __init__(self):
            self.Module = MockModule
            
        def Linear(self, *args):
            return "Linear layer"
        
        def Dropout(self, *args):
            return "Dropout layer"
            
    torch = MockTorch()
    nn = torch.nn
    PYTORCH_AVAILABLE = False

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1, hidden_size2):
        super(BinaryClassifier, self).__init__()
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))  # Sigmoid for binary classification
        return x

# Example usage:
# model = BinaryClassifier(input_size=20, hidden_size1=16, hidden_size2=8)
# criterion = nn.BCELoss()  # Binary Cross Entropy Loss
# optimizer = torch.optim.Adam(model.parameters(), lr=0.001)

if __name__ == "__main__":
    # Create an instance of the model
    model = BinaryClassifier(input_size=20, hidden_size1=16, hidden_size2=8)
    print(model)
    
    if PYTORCH_AVAILABLE:
        # Create a sample input
        sample_input = torch.randn(1, 20)
        
        # Forward pass
        output = model(sample_input)
        print(f"Input shape: {sample_input.shape}")
        print(f"Output shape: {output.shape}")
        print(f"Output value: {output.item():.4f}")
    else:
        print("Cannot run model forward pass without PyTorch.")