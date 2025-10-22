import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the specified extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def main():
    # Try to find an existing image in the workspace
    image_extensions = ['.jpg', '.jpeg', '.png', '.bmp', '.tiff', '.tif']
    input_image_path = None
    
    # Look for any image files in the current directory
    for file in os.listdir('.'):
        if any(file.lower().endswith(ext) for ext in image_extensions):
            input_image_path = file
            print(f"Found existing image: {input_image_path}")
            break
    
    # Load an image
    if input_image_path:
        img = cv2.imread(input_image_path)
    else:
        # If no image exists, create a simple colored image
        print("No existing image found, creating a sample image...")
        img = np.zeros((400, 600, 3), dtype=np.uint8)
        # Create a gradient or pattern for the sample image
        for i in range(400):
            for j in range(600):
                img[i, j] = [(i + j) % 255, (i * 2) % 255, (j * 2) % 255]
    
    if img is None:
        print(f"Could not load image from {input_image_path}")
        return
    
    print(f"Image loaded with shape: {img.shape}")
    
    # In a headless environment, we skip the display
    print("Processing image (skipping display in headless environment)")
    
    # Generate a random filename with .jpg extension
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    main()