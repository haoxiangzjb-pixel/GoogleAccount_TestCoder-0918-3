import cv2
import numpy as np
import os

# Load an image from the local directory
image_path = 'example_image.jpg'  # Replace with your image path
if os.path.exists(image_path):
    image = cv2.imread(image_path)
    if image is not None:
        # Display the image in a window
        cv2.imshow('Loaded Image', image)
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows() # Close the window

        # Save the loaded image to a new file with a random name
        random_filename = f'random_output_{np.random.randint(10000, 99999)}.jpg'
        cv2.imwrite(random_filename, image)
        print(f"Image saved as {random_filename}")
    else:
        print("Error: Could not load image. It might be corrupted or in an unsupported format.")
else:
    print(f"Error: Image file '{image_path}' not found.")