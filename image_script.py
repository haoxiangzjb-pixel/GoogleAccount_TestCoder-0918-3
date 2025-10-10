import cv2
import numpy as np
import os

# Load an image from file.
# For this example, we'll create a simple synthetic image if a file is not found.
image_path = 'example.jpg' # You can change this to the path of your image
if os.path.exists(image_path):
    image = cv2.imread(image_path)
    if image is None:
        print(f"Could not load image from {image_path}. Creating a sample image instead.")
        create_synthetic = True
    else:
        create_synthetic = False
else:
    print(f"Image file {image_path} not found. Creating a sample image instead.")
    create_synthetic = True

if create_synthetic:
    # Create a simple synthetic image (a red square on a black background)
    image = 255 * np.ones((300, 300, 3), dtype=np.uint8) # White background
    cv2.rectangle(image, (50, 50), (250, 250), (0, 0, 255), -1) # Red square

# Display the image in a window named 'Image Display'
cv2.imshow('Image Display', image)

# Wait for a key press indefinitely
cv2.waitKey(0)

# Destroy all windows created by cv2
cv2.destroyAllWindows()

# Save the image to a new file with a random name
import random
import string
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
cv2.imwrite(random_name, image)
print(f"Image saved as {random_name}")
