import cv2
import uuid
import os

# Load an image from file
image_path = "sample_image.png"
img = cv2.imread(image_path)

# Check if image was loaded successfully
if img is None:
    print(f"Error: Could not load image from {image_path}")
else:
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # Generate a random filename for saving
    random_filename = str(uuid.uuid4()) + ".png"
    
    # Save the image with the random filename
    cv2.imwrite(random_filename, img)
    print(f"Image saved as: {random_filename}")