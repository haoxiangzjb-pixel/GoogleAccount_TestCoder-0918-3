import cv2
import numpy as np
import os
import random
import string

def load_display_save_image(image_path=None):
    """
    Load an image using OpenCV, display it, and save it with a random name
    """
    # If no image path is provided, create a simple test image
    if image_path is None:
        # Create a simple test image (300x300 with a colored rectangle)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue, Green, Red - orange background
        # Draw a rectangle
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
        cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        original_img = img
        print("Created a test image since no image path was provided.")
    else:
        # Load the image from file
        original_img = cv2.imread(image_path)
        if original_img is None:
            print(f"Could not load image from {image_path}")
            return
        
        print(f"Loaded image from {image_path}")

    # Check if running in a headless environment
    import os
    if os.getenv('DISPLAY') is None:
        print("Running in headless environment, skipping display...")
    else:
        # Display the image (may not work in headless environments)
        try:
            cv2.imshow('Image Display', original_img)
            print("Displaying image. Press any key to continue...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the display window
        except cv2.error as e:
            print(f"Could not display image: {e}")
            print("Continuing to save the image...")

    # Generate a random filename for saving
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.png"
    
    # Save the image with the random name
    success = cv2.imwrite(output_filename, original_img)
    
    if success:
        print(f"Image saved as {output_filename}")
    else:
        print("Failed to save image")

# Example usage
if __name__ == "__main__":
    # You can provide an image path as argument, or it will create a test image
    load_display_save_image()  # Creates a test image
    
    # If you have an image file, you can call it like:
    # load_display_save_image("path/to/your/image.jpg")