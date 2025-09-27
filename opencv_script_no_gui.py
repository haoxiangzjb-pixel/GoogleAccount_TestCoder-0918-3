import cv2
import numpy as np
import os
import random
import string

# Create a simple image
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 100, 0]  # Fill the image with a blue color (BGR format)

# Save the script to a randomly named .py file
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
with open(random_name, 'w') as f:
    f.write('# This script was randomly generated\n')
    f.write('# It uses OpenCV to create, display, and interact with an image\n\n')
    f.write('import cv2\n')
    f.write('import numpy as np\n\n')
    f.write('image = np.zeros((300, 300, 3), dtype=np.uint8)\n')
    f.write('image[:] = [255, 100, 0]\n\n')
    f.write('cv2.imshow("Image", image)\n')
    f.write('cv2.waitKey(0)\n')
    f.write('cv2.destroyAllWindows()\n')

print(f'The script has been saved to {random_name}')