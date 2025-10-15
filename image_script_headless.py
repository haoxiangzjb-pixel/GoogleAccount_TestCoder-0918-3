import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

# Load an image (using a placeholder - in a real scenario, you'd have an image file)
# For demonstration purposes, we'll create a simple image if no image exists
image_path = "sample_image.jpg"  # Placeholder path

# Check if the image exists, if not, create a sample image
if not os.path.exists(image_path):
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 100]  # Blue tint
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    cv2.imwrite("sample_image.jpg", sample_image)
    print("Created a sample image: sample_image.jpg")
    image_path = "sample_image.jpg"

# Load the image
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    print(f"Successfully loaded image with shape: {image.shape}")
    
    # Instead of displaying the image (which requires GUI), we'll just process it
    # For example, we can get some basic information about the image
    height, width, channels = image.shape
    print(f"Image dimensions: {width}x{height}, Channels: {channels}")
    
    # Generate a random filename
    random_filename = generate_random_filename('.py')
    
    # Save this script with the random filename
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved with random filename: {random_filename}")