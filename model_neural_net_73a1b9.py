import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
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

# Example usage:
# Define the model
# input_features = 10  # Replace with the actual number of input features
# model = BinaryClassifier(input_size=input_features)

# Print the model architecture
# print(model)

# Save the model's state dictionary (recommended for PyTorch)
# torch.save(model.state_dict(), 'binary_classifier.pth')

# To load the model later:
# loaded_model = BinaryClassifier(input_size=input_features)
# loaded_model.load_state_dict(torch.load('binary_classifier.pth'))
# loaded_model.eval()