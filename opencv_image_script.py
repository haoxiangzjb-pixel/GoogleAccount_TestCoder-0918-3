import cv2
import numpy as np
import os
import random
import string

def load_and_display_image(image_path=None):
    """
    Load an image using OpenCV. In a headless environment, we'll skip display.
    If no image path is provided, creates a sample image.
    """
    # If no image path provided, create a sample image
    if image_path is None or not os.path.exists(image_path):
        print("No image provided or image not found. Creating a sample image...")
        # Create a sample image (300x300 with random colors)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        # Add some shapes to make it interesting
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
        cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    else:
        # Load the image from the provided path
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}. Creating a sample image instead...")
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)
            cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)
            cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # In a headless environment, skip the display
    import os
    if os.environ.get('DISPLAY'):
        try:
            # Try to display the image
            cv2.imshow('Image Display', img)
            print("Press any key to close the image window...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close all windows
        except cv2.error as e:
            print(f"Could not display image: {e}")
    else:
        print("Running in headless environment, skipping image display")
    
    return img

def save_randomly_named_file(content, extension='.py'):
    """
    Save content to a file with a random name and specified extension
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_name}{extension}"
    
    # Write the content to the file
    with open(filename, 'w') as f:
        f.write(content)
    
    print(f"File saved as: {filename}")
    return filename

if __name__ == "__main__":
    # Load and display an image (with sample if no image provided)
    img = load_and_display_image()  # Pass an image path if you have one
    
    # Create the content for a new random file
    script_content = '''import cv2
import numpy as np

# This is a randomly named OpenCV script
def process_image():
    # Create a sample image
    img = np.zeros((200, 200, 3), dtype=np.uint8)
    cv2.rectangle(img, (50, 50), (150, 150), (0, 255, 0), -1)
    cv2.imshow('Random Image', img)
    cv2.waitKey(0)
    cv2.destroyAllWindows()

if __name__ == "__main__":
    process_image()
'''
    
    # Save the script with a random name
    save_randomly_named_file(script_content, '.py')