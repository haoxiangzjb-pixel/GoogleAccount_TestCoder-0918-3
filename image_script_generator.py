import cv2
import numpy as np
import os

# Load an image from file (replace 'path_to_image.jpg' with your image path)
# For this example, we'll create a simple synthetic image if a file isn't available.
# image = cv2.imread('path_to_image.jpg')
# For demonstration, let's create a simple image programmatically.
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 100, 0]  # Fill with blue color (BGR format)

if image is None:
    print("Error: Could not load image.")
else:
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    print("Press any key on the image window to close it and continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window

    # Generate a random filename for the Python script
    import random
    import string
    random_filename = "script_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"

    # Save this script (or any content) to the generated random filename
    # For this task, we'll save a copy of this script's content to the random file.
    # In a real scenario, you might save different content.
    script_content = '''import cv2
import numpy as np

# Load an image from file
image = cv2.imread('path_to_image.jpg') # You would need to replace this path

if image is None:
    print("Error: Could not load image.")
else:
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    print("Press any key on the image window to close it and continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window

    # Save the image to a new file (optional step in this context)
    # cv2.imwrite('output_image.jpg', image)
'''

    with open(random_filename, 'w') as f:
        f.write(script_content)

    print(f"Script saved with random name: {random_filename}")
