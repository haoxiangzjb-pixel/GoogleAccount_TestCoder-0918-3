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
    # Create a sample image for demonstration (since we don't have a specific image to load)
    # In a real scenario, you would load an actual image file
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'Sample Image', (70, 140), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("Image created successfully")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Read this script's content
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    # Write the script content to the new random filename
    with open(random_filename, 'w') as dest_file:
        dest_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()