import numpy as np
from sklearn.linear_model import LinearRegression
from sklearn.model_selection import train_test_split
from sklearn.metrics import mean_squared_error, mean_absolute_error
import joblib

# Generate sample data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1)
y = 2 * X.flatten() + 1 + 0.1 * np.random.randn(100)

# Split the data into training and testing sets
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

# Create and train the linear regression model
model = LinearRegression()
model.fit(X_train, y_train)

# Make predictions
y_pred = model.predict(X_test)

# Evaluate the model
mse = mean_squared_error(y_test, y_pred)
mae = mean_absolute_error(y_test, y_pred)

print("Model Coefficients:")
print(f"Slope: {model.coef_[0]:.4f}")
print(f"Intercept: {model.intercept_:.4f}")
print(f"Mean Squared Error: {mse:.4f}")
print(f"Mean Absolute Error: {mae:.4f}")

# Display some predictions vs actual values
print("\nSample predictions vs actual values:")
for i in range(5):
    print(f"Predicted: {y_pred[i]:.4f}, Actual: {y_test[i]:.4f}")

# Save the model
joblib.dump(model, 'linear_regression_model.pkl')
print("\nModel saved as 'linear_regression_model.pkl'")

# Demonstrate loading the model
loaded_model = joblib.load('linear_regression_model.pkl')
test_prediction = loaded_model.predict([[0.5]])
print(f"\nPrediction for input 0.5 using loaded model: {test_prediction[0]:.4f}")