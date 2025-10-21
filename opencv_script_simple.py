import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_process_image(image_path):
    """
    Load an image using OpenCV and save a copy with a random name.
    Skip display in headless environments.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully. Shape: {img.shape}")
    
    # Generate a random filename and save a modified version of the script
    random_filename = generate_random_filename('.py')
    
    # Save a simple script to the randomly named file
    script_content = '''import cv2
import numpy as np

def simple_image_operation(image_path):
    """
    Load an image and perform a simple operation.
    """
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully. Shape: {img.shape}")
    # Example: flip the image horizontally
    flipped_img = cv2.flip(img, 1)
    
    # Save the flipped image
    output_path = "flipped_" + image_path
    cv2.imwrite(output_path, flipped_img)
    print(f"Flipped image saved to {output_path}")

# Example usage
if __name__ == "__main__":
    # You can change this path to any image file you want to test
    image_path = "test_image.jpg"  # Replace with your image path
    simple_image_operation(image_path)
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")
    
    return random_filename

# Example usage
if __name__ == "__main__":
    # Create a sample image programmatically
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue color
    
    # Save the sample image
    sample_image_path = "sample_image.jpg"
    cv2.imwrite(sample_image_path, sample_img)
    
    print(f"Sample image created: {sample_image_path}")
    
    # Process the image and save script with random name
    random_script_name = load_and_process_image(sample_image_path)
    
    print(f"Randomly named script: {random_script_name}")
    
    # Clean up the sample image
    if os.path.exists(sample_image_path):
        os.remove(sample_image_path)