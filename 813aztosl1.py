import tensorflow as tf
import numpy as np

# This is a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

model.compile(optimizer='adam', 
              loss='mean_squared_error',
              metrics=['mae'])

# The model is ready to be trained with data:
# X = np.random.rand(100, 1).astype(np.float32)
# y = 2 * X + 1 + np.random.randn(100, 1).astype(np.float32) * 0.1
# model.fit(X, y, epochs=10)

# Or you can make predictions once trained:
# prediction = model.predict(np.array([[0.5]]))
