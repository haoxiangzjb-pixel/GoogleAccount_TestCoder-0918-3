import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def process_image(input_path):
    # Load an image from file
    image = cv2.imread(input_path)
    
    if image is None:
        print(f"Error: Could not load image from {input_path}")
        return
    
    # In headless environments, skip the display functionality
    # Check if we're in a headless environment by trying to access display info
    import os
    display = os.environ.get('DISPLAY')
    if not display:
        print("Running in headless environment, skipping image display...")
    else:
        try:
            # Display the image
            cv2.imshow('Loaded Image', image)
            
            # Wait for a key press and then close the window
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except:
            print("Could not display image (running in headless environment)")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Error: Could not save image")

if __name__ == "__main__":
    # For this example, we'll create a simple test image since we don't know if there are images in workspace
    test_image = np.zeros((300, 300, 3), dtype=np.uint8)
    test_image[:] = [255, 100, 50]  # Blue background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(test_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(test_image, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the test image
    test_filename = "test_input.jpg"
    cv2.imwrite(test_filename, test_image)
    print(f"Created test image: {test_filename}")
    
    # Process the test image
    process_image(test_filename)