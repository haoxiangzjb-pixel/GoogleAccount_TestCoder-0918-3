import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"random_script_{timestamp}_{random_string}.py"

def is_headless():
    """Check if running in a headless environment"""
    return not os.environ.get('DISPLAY') and not os.environ.get('WAYLAND_DISPLAY')

def load_and_display_image(image_path):
    """
    Load an image, display it (if possible), and save this script with a random name
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return False
    
    # Print image info
    height, width, channels = img.shape
    print(f"Image loaded successfully: {width}x{height} pixels, {channels} channels")
    
    # Check if we're in a headless environment before trying to display
    if is_headless():
        print("Running in headless environment - skipping image display")
    else:
        try:
            cv2.imshow('Loaded Image', img)
            print("Displaying image. Press any key in the image window to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error as e:
            print(f"Could not display image: {e}")
            print("Image loaded but not displayed due to environment limitations")
    
    # Create a simple OpenCV script that does the same operations
    script_content = f'''import cv2
import numpy as np
import os

def is_headless():
    """Check if running in a headless environment"""
    return not os.environ.get('DISPLAY') and not os.environ.get('WAYLAND_DISPLAY')

def main():
    # Load and display image
    img = cv2.imread('{image_path}')
    
    if img is None:
        print("Error: Could not load image")
        return
    
    # Print image info
    height, width, channels = img.shape
    print(f"Image loaded successfully: {{width}}x{{height}} pixels, {{channels}} channels")
    
    # Check if we're in a headless environment before trying to display
    if is_headless():
        print("Running in headless environment - skipping image display")
    else:
        try:
            cv2.imshow('Loaded Image', img)
            print("Displaying image. Press any key in the image window to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error as e:
            print(f"Could not display image: {{e}}")
            print("Image loaded but not displayed due to environment limitations")

if __name__ == "__main__":
    main()
'''
    
    # Generate random filename and save the script
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")
    return True

def create_sample_image():
    """Create a sample image if no image is provided"""
    # Create a sample image with different colored rectangles
    img = np.zeros((400, 600, 3), dtype=np.uint8)
    
    # Add some colored rectangles to make it interesting
    cv2.rectangle(img, (50, 50), (200, 150), (255, 0, 0), -1)  # Blue rectangle
    cv2.rectangle(img, (250, 50), (400, 150), (0, 255, 0), -1)  # Green rectangle
    cv2.rectangle(img, (50, 200), (200, 300), (0, 0, 255), -1)  # Red rectangle
    cv2.rectangle(img, (250, 200), (400, 300), (255, 255, 0), -1)  # Cyan rectangle
    
    # Add some text
    cv2.putText(img, 'Sample Image', (50, 350), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    cv2.imwrite('sample_image.jpg', img)
    print("Created sample image: sample_image.jpg")
    return 'sample_image.jpg'

def main():
    print("OpenCV Image Processor")
    
    # Check if an image path was provided as argument
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
    else:
        # Create a sample image if no path provided
        image_path = create_sample_image()
    
    # Process the image
    success = load_and_display_image(image_path)
    
    if success:
        print("Processing completed successfully!")
    else:
        print("Processing failed!")

if __name__ == "__main__":
    main()