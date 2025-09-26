import cv2
import numpy as np
import os

# Load an image from the current directory. You might need to change the path.
image_path = 'example.jpg' # Replace with your image path
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    print("Press any key on the image window to close it and continue...")
    cv2.waitKey(0) # Wait for a key press
    cv2.destroyAllWindows() # Close the window

    # Generate a random filename for the output image
    random_filename = f"output_image_{np.random.randint(10000, 99999)}.jpg"
    success = cv2.imwrite(random_filename, image)

    if success:
        print(f"Image successfully saved as {random_filename}")
    else:
        print("Failed to save the image.")