import cv2
import numpy as np
import os

# Load an image from file.
# For demonstration, we'll create a simple synthetic image if a file isn't provided.
# In a real scenario, replace 'path_to_your_image.jpg' with the actual image path.
image_path = 'path_to_your_image.jpg'

# Check if the image file exists, otherwise create a blank image
if os.path.exists(image_path):
    image = cv2.imread(image_path)
    print(f"Image loaded from {image_path}")
else:
    # Create a blank white image (300x300 pixels, 3 channels for RGB/BGR)
    image = 255 * np.ones((300, 300, 3), dtype=np.uint8)
    print("Image file not found. Created a blank white image.")

# Skip displaying the image as there is no display server available.
print("Skipping image display as no display server is available.")

# Save the image to a new file with a random name
import random
import string

random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.jpg'
cv2.imwrite(random_name, image)
print(f"Image saved as {random_name}")