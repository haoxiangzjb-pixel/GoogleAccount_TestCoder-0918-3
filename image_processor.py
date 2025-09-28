import cv2
import numpy as np
import os

# Load an image from the current directory, assuming a common name for the demo
# In a real scenario, you might pass the filename as an argument
image_filename = 'sample_image.jpg' # This file might not exist, so we'll create a blank one first as a demo
if os.path.exists(image_filename):
    image = cv2.imread(image_filename)
    if image is None:
        print(f"Could not load image {image_filename}. Creating a blank image.")
        image = np.zeros((300, 300, 3), dtype=np.uint8)
else:
    print(f"Image file {image_filename} not found. Creating a blank image.")
    image = np.zeros((300, 300, 3), dtype=np.uint8)

# (Display functionality removed for headless environment)
print("Image loaded/created successfully. Skipping display in headless environment.")

# Save the (potentially modified) image array to a new file with a random name
import random
import string
random_name = 'processed_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.jpg'
cv2.imwrite(random_name, image)
print(f"Image saved as {random_name}")
