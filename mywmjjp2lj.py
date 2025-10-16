import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def main():
    # Load an image (using a placeholder; in a real scenario, you'd have an image file)
    # For this example, I'll create a simple test image if no image exists
    test_image_path = 'test_image.jpg'
    
    # Create a simple test image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image for testing
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 0, 0]  # Blue background
        cv2.rectangle(img, (50, 50), (250, 250), [0, 255, 0], -1)  # Green square
        cv2.putText(img, 'TEST', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 2, [0, 0, 0], 2)
        cv2.imwrite(test_image_path, img)
        print(f"Created test image: {test_image_path}")
    
    # Load the image
    image = cv2.imread(test_image_path)
    
    if image is None:
        print(f"Could not load image from {test_image_path}")
        return
    
    # Check if we're in a headless environment before displaying
    try:
        # Display the image
        cv2.imshow('Loaded Image', image)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()  # Close the window
    except cv2.error as e:
        print(f"Could not display image in this environment: {e}")
        print("Image loaded successfully but not displayed (headless environment)")
    
    # Generate a random filename and save the script to it
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()