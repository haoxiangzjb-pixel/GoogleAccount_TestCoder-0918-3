import cv2
import numpy as np
import os

# Load an image from the system (using a common default image path, or create a blank one if it doesn't exist)
image_path = 'lena.png' # Using a common test image name, will create a blank one if it doesn't exist
if os.path.exists(image_path):
    img = cv2.imread(image_path)
    print(f"Image loaded from {image_path}")
else:
    # Create a blank 300x300 white image if the file doesn't exist
    img = np.ones((300, 300, 3), dtype=np.uint8) * 255
    print("Default image not found. Created a blank white image.")

# Display the image in a window
# NOTE: This will fail in headless environments like this one.
# cv2.imshow('Loaded Image', img)
# cv2.waitKey(0)  # Wait for a key press
# cv2.destroyAllWindows()  # Close the window

print("This is a basic image processing script saved with a random name.")
