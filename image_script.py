import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a simple image programmatically
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    
    # Draw some shapes to make the image visible
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)
    cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # In a headless environment, we'll skip displaying the image
    # and just save it to a file
    cv2.imwrite('sample_image.jpg', image)
    print("Image created and saved as sample_image.jpg")
    
    # Generate a random filename and save this script to that file
    random_filename = generate_random_filename()
    
    # Read the current script and write it to the new random filename
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()