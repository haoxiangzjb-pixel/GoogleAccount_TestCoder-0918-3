import cv2
import numpy as np
import random
import string

def process_image():
    # Load an image from file
    image = cv2.imread('test_image.jpg')
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    # Since we're in a headless environment, we'll skip displaying the image
    # and just print information about it instead
    print(f"Image loaded successfully with dimensions: {image.shape[1]}x{image.shape[0]} pixels")
    print(f"Image channels: {image.shape[2]}")
    
    # Save the image data to a randomly named .py file
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Create content for the random .py file
    content = f'''# Randomly generated file containing image data
# Original image shape: {image.shape}
# This file was created as part of the image processing task

import numpy as np
import cv2

# Image data would be stored here if needed
print("This is a randomly named Python file: {{random_name}}")
print("Original image dimensions: {image.shape[1]}x{image.shape[0]} pixels")
'''
    
    with open(random_name, 'w') as f:
        f.write(content)
    
    print(f"Created random .py file: {random_name}")
    print("Image processing complete!")

if __name__ == "__main__":
    process_image()