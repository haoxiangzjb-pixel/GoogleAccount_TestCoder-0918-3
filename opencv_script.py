import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save a copy with a random name.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename('.py')
    # Save the script content to the randomly named file
    script_content = '''import cv2
import numpy as np

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save a copy.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

# Example usage
if __name__ == "__main__":
    # You can change this path to any image file you want to test
    image_path = "test_image.jpg"  # Replace with your image path
    load_and_display_image(image_path)
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")
    
    return random_filename

# Example usage
if __name__ == "__main__":
    # Note: You'll need to have an image file to test this
    # For now, I'll create a simple image programmatically to demonstrate
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue color
    
    # Save the sample image
    cv2.imwrite("sample_image.jpg", sample_img)
    
    # Now load and display it
    load_and_display_image("sample_image.jpg")
    
    # Clean up the sample image
    if os.path.exists("sample_image.jpg"):
        os.remove("sample_image.jpg")