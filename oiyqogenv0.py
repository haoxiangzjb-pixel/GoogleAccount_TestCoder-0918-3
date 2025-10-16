import cv2
import numpy as np
import random
import string

def load_and_process_image(image_path):
    """Load an image, display its info, and save it"""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is not None:
        print(f"Image loaded successfully with shape: {{img.shape}}")
        
        # In a headless environment, skip display
        print("Skipping image display in headless environment")
        
        # Save the image with a new name
        import os
        name, ext = os.path.splitext(image_path)
        random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ext
        cv2.imwrite(random_name, img)
        print(f"Image saved as: {{random_name}}")
    else:
        print("Could not load image")

# Example usage
# Since we don't have a specific image in this context, we'll create one
sample_img = np.zeros((200, 200, 3), dtype=np.uint8)
sample_img[:] = [100, 150, 200]  # Light blue color background
cv2.rectangle(sample_img, (50, 50), (150, 150), (0, 255, 0), 2)
random_img_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
cv2.imwrite(random_img_name, sample_img)
print(f"Created sample image: {{random_img_name}}")

# Process the created image
load_and_process_image(random_img_name)
