import cv2
import numpy as np
import os

# Load an image from file
# Replace 'path_to_your_image.jpg' with the actual path to your image file.
image_path = '/workspace/placeholder_image.jpg'  # Using the generated placeholder image
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}. Please check the file path.")
else:
    # Generate a random filename for the saved image
    random_filename = f"processed_image_{np.random.randint(10000, 99999)}.tiff"
    success = cv2.imwrite(random_filename, image)

    if success:
        print(f"Image successfully saved as {random_filename}")
    else:
        print("Failed to save the image.")