import cv2
import numpy as np
import os

# Load an image from the workspace directory
image_path = '/workspace/first.txt'  # Using an existing file as a placeholder
# Note: This script assumes an image file exists. For demonstration, we'll create a blank image.
# image = cv2.imread(image_path)

# Create a blank image (white background) for demonstration since no specific image was provided
image = 255 * np.ones(shape=[512, 512, 3], dtype=np.uint8)

if image is not None:
    # Generate a random filename for the saved image
    random_filename = f"output_image_{np.random.randint(10000, 99999)}.png"
    success = cv2.imwrite(random_filename, image)
    if success:
        print(f"Image saved as {random_filename}")
    else:
        print("Failed to save image.")
else:
    print("Could not load image. Please check the file path.")