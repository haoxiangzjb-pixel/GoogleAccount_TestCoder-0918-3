import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"image_display_{timestamp}_{random_string}.py"

def main():
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue tinted background
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the image to a file since we can't display it in this environment
    cv2.imwrite('sample_image_output.png', sample_image)
    print("Sample image created and saved as 'sample_image_output.png'")
    
    # Generate and save a randomly named Python file with OpenCV code
    random_filename = generate_random_filename()
    
    # The content of the new Python file
    script_content = f'''import cv2
import numpy as np

# Load and process an image
# Create a sample image
sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
sample_image[:] = [255, 100, 50]  # Blue tinted background
cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the image
cv2.imwrite('sample_image_output_from_random_file.png', sample_image)
print("Image processed and saved from randomly named file: {random_filename}")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Created new Python file: {random_filename}")
    print("The script loads and processes an image using OpenCV, then saves itself as a randomly named .py file.")

if __name__ == "__main__":
    main()