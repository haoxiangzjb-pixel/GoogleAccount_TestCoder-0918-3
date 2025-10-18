import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def process_image(input_path):
    # Load an image
    image = cv2.imread(input_path)
    
    if image is None:
        print(f"Error: Could not load image from {input_path}")
        return
    
    # Print image info instead of displaying (since we're in a headless environment)
    height, width, channels = image.shape
    print(f"Image loaded successfully: {width}x{height} pixels, {channels} channels")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save the image")

# Example usage - we'll create a simple image if no input is provided
if __name__ == "__main__":
    # Create a sample image if no image exists
    sample_image_path = "sample_image.jpg"
    
    # Create a simple colored image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue, Green, Red
    
    # Add some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the sample image
    cv2.imwrite(sample_image_path, sample_image)
    
    # Process the sample image
    process_image(sample_image_path)