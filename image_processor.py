import cv2
import numpy as np
import os

# Load an image from file
# For this example, we'll create a simple synthetic image if a file isn't provided.
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 105, 180]  # Pink background
cv2.rectangle(image, (100, 100), (200, 200), (0, 255, 0), -1)  # Green square



# Save the image to a file with a random name
random_filename = f"output_image_{np.random.randint(10000, 99999)}.png"
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")
