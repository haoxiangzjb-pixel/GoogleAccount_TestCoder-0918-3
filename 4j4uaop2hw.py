import cv2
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
