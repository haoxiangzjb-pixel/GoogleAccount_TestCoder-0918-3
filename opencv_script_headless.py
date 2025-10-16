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
    
    # Check if display is available
    display_available = True
    try:
        # Try to create a window to see if display is available
        cv2.imshow('Test', np.zeros((10, 10, 3), dtype=np.uint8))
        cv2.waitKey(1)
        cv2.destroyWindow('Test')
    except cv2.error:
        display_available = False
    
    if display_available:
        # Display the image if display is available
        cv2.imshow('Sample Image', sample_image)
        print("Displaying sample image. Press any key to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    else:
        print("Display not available, saving image to file instead...")
        # Save the image to a file since we can't display it
        cv2.imwrite('sample_image_output.png', sample_image)
        print("Sample image saved as 'sample_image_output.png'")
    
    # Create a new Python script with the OpenCV code
    random_filename = generate_random_filename()
    
    # The content of the new Python file
    script_content = '''import cv2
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

# Create a sample image
sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
sample_image[:] = [255, 100, 50]  # Blue tinted background
cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Check if display is available
display_available = True
try:
    # Try to create a window to see if display is available
    cv2.imshow('Test', np.zeros((10, 10, 3), dtype=np.uint8))
    cv2.waitKey(1)
    cv2.destroyWindow('Test')
except cv2.error:
    display_available = False

if display_available:
    # Display the image if display is available
    cv2.imshow('Sample Image', sample_image)
    print("Displaying sample image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
else:
    print("Display not available, saving image to file instead...")
    # Save the image to a file since we can't display it
    cv2.imwrite('sample_image_output.png', sample_image)
    print("Sample image saved as 'sample_image_output.png'")

# Generate and save another random Python file
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write("# This is another randomly named Python file\\nprint(\\"Hello from a randomly named file!\\")")
    
print(f"Created new Python file: {random_filename}")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Created new Python file: {random_filename}")
    print("The script loads and displays an image using OpenCV (or saves if display not available), then saves itself as a randomly named .py file.")

if __name__ == "__main__":
    main()