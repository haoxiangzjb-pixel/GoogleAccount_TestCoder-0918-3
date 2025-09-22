# Note: This is a PyTorch-based implementation. To run this code, you need to have PyTorch installed.
# You can install it with: pip install torch

try:
    import torch
    import torch.nn as nn
    import torch.optim as optim
    import torch.nn.functional as F
    PYTORCH_AVAILABLE = True
except ImportError:
    print("PyTorch is not installed. This is a PyTorch model implementation.")
    print("To run this code, please install PyTorch with: pip install torch")
    PYTORCH_AVAILABLE = False

if PYTORCH_AVAILABLE:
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
    if __name__ == "__main__":
        # Create a model instance
        model = BinaryClassifier(input_size=20, hidden_size1=16, hidden_size2=8)
        
        # Create some dummy data for testing
        batch_size = 32
        input_size = 20
        dummy_data = torch.randn(batch_size, input_size)
        
        # Forward pass
        output = model(dummy_data)
        
        print(f"Input shape: {dummy_data.shape}")
        print(f"Output shape: {output.shape}")
        print(f"Output sample (first 5 predictions): {output[:5].detach().numpy().flatten()}")
        
        # Binary cross-entropy loss for binary classification
        criterion = nn.BCELoss()
        
        # Adam optimizer
        optimizer = optim.Adam(model.parameters(), lr=0.001)
        
        print("\nModel architecture:")
        print(model)
else:
    # PyTorch not available - just show the model structure
    print("\nModel Structure:")
    print("BinaryClassifier:")
    print("  Linear(input_size -> hidden_size1) -> ReLU -> Dropout(0.2)")
    print("  Linear(hidden_size1 -> hidden_size2) -> ReLU -> Dropout(0.2)")
    print("  Linear(hidden_size2 -> 1) -> Sigmoid")
    print("\nThis is a 3-layer neural network for binary classification with dropout regularization.")