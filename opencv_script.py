import cv2
import numpy as np
import os

# Load an image from file.
# For demonstration, we'll create a simple image if a file isn't provided.
# You can replace this with cv2.imread('path_to_your_image.jpg')
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 100, 0]  # Fill the image with a blue color (BGR format)

# Display the image in a window named 'Image'
cv2.imshow('Image', image)

# Wait for a key press indefinitely
cv2.waitKey(0)

# Destroy all windows created by cv2
cv2.destroyAllWindows()

# Save the script to a randomly named .py file
import random
import string

random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
with open(random_name, 'w') as f:
    f.write('# This script was randomly generated\\n')
    f.write('# It uses OpenCV to create, display, and interact with an image\\n\\n')
    f.write('import cv2\\n')
    f.write('import numpy as np\\n\\n')
    f.write('image = np.zeros((300, 300, 3), dtype=np.uint8)\\n')
    f.write('image[:] = [255, 100, 0]\\n\\n')
    f.write('cv2.imshow(\"Image\", image)\\n')
    f.write('cv2.waitKey(0)\\n')
    f.write('cv2.destroyAllWindows()\\n')

print(f'The script has been saved to {random_name}')