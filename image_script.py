import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext=".py"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{ext}"

def load_display_save_image():
    # Create a sample image (since we don't know if a specific image exists)
    # In a real scenario, you would load an existing image with cv2.imread()
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color background
    
    # Draw some text on the image
    cv2.putText(sample_image, 'Sample Image', (50, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Skip display in headless environments
    print("Image created in memory.")
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Save a new Python script with OpenCV functionality to the random filename
    new_script_content = '''import cv2
import numpy as np

def create_and_save_image():
    # Create a sample image in memory
    img = np.zeros((250, 250, 3), dtype=np.uint8)
    img[:] = [0, 150, 255]  # Orange color background
    
    # Add some text
    cv2.putText(img, 'OpenCV Image', (30, 125), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("OpenCV image created in memory!")
    # In a real scenario with display available, you could show the image:
    # cv2.imshow('Created Image', img)
    # cv2.waitKey(0)
    # cv2.destroyAllWindows()

if __name__ == "__main__":
    create_and_save_image()
'''
    
    with open(random_filename, 'w') as f:
        f.write(new_script_content)
    
    print(f"New OpenCV script saved as: {random_filename}")

if __name__ == "__main__":
    load_display_save_image()