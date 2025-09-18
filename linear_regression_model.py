import tensorflow as tf
import numpy as np

# Generate sample data for linear regression
# y = 3x + 2 + noise
np.random.seed(42)
x_data = np.random.randn(100).astype(np.float32)
y_data = 3 * x_data + 2 + 0.1 * np.random.randn(100).astype(np.float32)

# Define the model parameters
W = tf.Variable(tf.random.normal([1]), name='weight')
b = tf.Variable(tf.zeros([1]), name='bias')

# Define the linear regression model
def linear_model(x):
    return W * x + b

# Define the loss function (Mean Squared Error)
def loss_fn(y_true, y_pred):
    return tf.reduce_mean(tf.square(y_true - y_pred))

# Define the optimizer
optimizer = tf.optimizers.SGD(0.01)

# Training function
def train_step(x, y):
    with tf.GradientTape() as tape:
        predictions = linear_model(x)
        loss = loss_fn(y, predictions)
    gradients = tape.gradient(loss, [W, b])
    optimizer.apply_gradients(zip(gradients, [W, b]))
    return loss

# Training loop
print("Training the linear regression model...")
for epoch in range(100):
    loss = train_step(x_data, y_data)
    if epoch % 10 == 0:
        print(f"Epoch: {epoch}, Loss: {loss.numpy():.4f}, Weight: {W.numpy()[0]:.4f}, Bias: {b.numpy()[0]:.4f}")

print(f"\nFinal model parameters:")
print(f"Weight (W): {W.numpy()[0]:.4f} (Expected ~3.0)")
print(f"Bias (b): {b.numpy()[0]:.4f} (Expected ~2.0)")

# Save the model
model = tf.function(linear_model)
tf.saved_model.save(model, 'linear_regression_saved_model')

print("\nModel saved to 'linear_regression_saved_model' directory")