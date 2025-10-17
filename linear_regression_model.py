import numpy as np
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_squared_error, mean_absolute_error
import random

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)

# Generate random filename
def generate_random_filename():
    import string
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

# Create synthetic data for linear regression
X = np.random.randn(1000, 1)
true_weight = 2.5
true_bias = 0.5
y = true_weight * X.flatten() + true_bias + 0.1 * np.random.randn(1000)

# Reshape y to be a column vector
y = y.reshape(-1, 1)

# Split data into train and test sets
train_size = int(0.8 * len(X))
X_train, X_test = X[:train_size], X[train_size:]
y_train, y_test = y[:train_size], y[train_size:]

# Build the model
model = LinearRegression()

# Train the model
print("Training the model...")
model.fit(X_train, y_train.flatten())

# Evaluate the model
y_pred = model.predict(X_test)
mse = mean_squared_error(y_test, y_pred)
mae = mean_absolute_error(y_test, y_pred)

print(f"Test MSE: {mse:.4f}")
print(f"Test MAE: {mae:.4f}")

# Get the learned parameters
learned_weight = model.coef_[0]
learned_bias = model.intercept_
print(f"Learned weight: {learned_weight:.4f} (true: {true_weight})")
print(f"Learned bias: {learned_bias:.4f} (true: {true_bias})")

# Generate random filename and save this script
random_filename = generate_random_filename()
script_content = '''import numpy as np
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_squared_error, mean_absolute_error
import random

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)

# Create synthetic data for linear regression
X = np.random.randn(1000, 1)
true_weight = 2.5
true_bias = 0.5
y = true_weight * X.flatten() + true_bias + 0.1 * np.random.randn(1000)

# Reshape y to be a column vector
y = y.reshape(-1, 1)

# Split data into train and test sets
train_size = int(0.8 * len(X))
X_train, X_test = X[:train_size], X[train_size:]
y_train, y_test = y[:train_size], y[train_size:]

# Build the model
model = LinearRegression()

# Train the model
print("Training the model...")
model.fit(X_train, y_train.flatten())

# Evaluate the model
y_pred = model.predict(X_test)
mse = mean_squared_error(y_test, y_pred)
mae = mean_absolute_error(y_test, y_pred)

print(f"Test MSE: {{mse:.4f}}")
print(f"Test MAE: {{mae:.4f}}")

# Get the learned parameters
learned_weight = model.coef_[0]
learned_bias = model.intercept_
print(f"Learned weight: {{learned_weight:.4f}} (true: {true_weight})")
print(f"Learned bias: {{learned_bias:.4f}} (true: {true_bias})")
'''

with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Scikit-learn linear regression model script saved as: {random_filename}")