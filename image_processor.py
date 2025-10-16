import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Create a sample image for demonstration since we don't know if an image exists
    # In a real scenario, you would load an actual image file
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue tinted background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # In headless environments, we'll skip the display and just save the image
    print("Running in headless environment, skipping image display...")
    print("Saving image to file...")
    cv2.imwrite('sample_image.png', sample_image)
    print("Sample image saved as 'sample_image.png'")
    
    # Generate a random filename for the Python script
    random_filename = generate_random_filename()
    
    # Write a simple OpenCV script to the randomly named file
    script_content = f'''# Randomly generated OpenCV script - {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}
import cv2
import numpy as np

def load_and_display_image():
    # This would load and display an actual image in a real scenario
    print("This is a randomly named Python file: {random_filename}")
    print("It was generated as part of the OpenCV task.")
    
    # Create and display a sample image
    img = np.zeros((200, 200, 3), dtype=np.uint8)
    img[:] = [100, 150, 200]  # Light blue background
    cv2.putText(img, 'Random File', (50, 100), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.6, (255, 255, 255), 2)
    
    # In headless environment, just save the image
    cv2.imwrite('random_file_image.png', img)
    print("Image saved as 'random_file_image.png'")

if __name__ == "__main__":
    load_and_display_image()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Created randomly named Python file: {random_filename}")
    print("Original script completed.")

if __name__ == "__main__":
    main()