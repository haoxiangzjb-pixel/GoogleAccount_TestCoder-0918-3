import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.jpg"

def main():
    # Load an image (using a sample image path - you can change this)
    # If no image exists at this path, we'll create a simple colored image
    try:
        # Try to load an existing image
        img = cv2.imread('sample_image.jpg')
        
        # If the image doesn't exist, create a simple colored image
        if img is None:
            print("Sample image not found, creating a sample image...")
            img = np.zeros((400, 600, 3), dtype=np.uint8)
            # Create a gradient or pattern for the sample image
            for i in range(400):
                for j in range(600):
                    img[i, j] = [(i + j) % 255, (i * 2) % 255, (j * 2) % 255]
        
        # Skip image display in headless environments since it causes errors
        print("Image loaded/created successfully (skipping display in headless environment)")
        
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Save the image with the random filename
        success = cv2.imwrite(random_filename, img)
        
        if success:
            print(f"Image saved successfully as {random_filename}")
        else:
            print("Failed to save the image")
            
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    main()