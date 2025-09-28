import cv2
import numpy as np
import os

def process_image(image_path):
    """
    Loads an image, displays it, and saves a processed version (grayscale) with a random name.
    """
    # Load the image
    img = cv2.imread(image_path)

    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return

    # Display the original image
    cv2.imshow('Original Image', img)
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows() # Close the display window

    # Create a simple processed version (grayscale)
    gray_img = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)

    # Generate a random filename for the processed image
    random_filename = f"processed_image_{np.random.randint(10000, 99999)}.jpg"

    # Save the processed image
    success = cv2.imwrite(random_filename, gray_img)
    if success:
        print(f"Processed image saved as {random_filename}")
    else:
        print("Error saving the processed image.")

if __name__ == "__main__":
    # Example usage, replace with your image path
    input_image_path = "path/to/your/input/image.jpg"
    process_image(input_image_path)
