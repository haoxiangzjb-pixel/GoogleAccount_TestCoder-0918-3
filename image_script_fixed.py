import cv2
import numpy as np
import os
import random
import string

# NOTE: This will fail in headless environments like this one due to OpenCV GUI initialization.
# Load an image from the system (using a common default image path, or create a blank one if it doesn't exist)
# image_path = 'lena.png' # Using a common test image name, will create a blank one if it doesn't exist
# if os.path.exists(image_path):
#     img = cv2.imread(image_path)
#     print(f"Image loaded from {image_path}")
# else:
# Create a blank 300x300 white image if the file doesn't exist
img = np.ones((300, 300, 3), dtype=np.uint8) * 255
print("Created a blank white image for the headless environment.")

# Display the image in a window
# NOTE: This will also fail in headless environments.
# cv2.imshow('Loaded Image', img)
# cv2.waitKey(0)  # Wait for a key press
# cv2.destroyAllWindows()  # Close the window

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Get a unique random filename
script_filename = generate_random_filename()
while os.path.exists(script_filename):
    script_filename = generate_random_filename()

# Write a basic version of the script to the new file
basic_script_content = '''import cv2
import numpy as np
import os

# Load an image from the system (using a common default image path, or create a blank one if it doesn't exist)
image_path = 'lena.png' # Using a common test image name, will create a blank one if it doesn't exist
if os.path.exists(image_path):
    img = cv2.imread(image_path)
    print(f"Image loaded from {image_path}")
else:
    # Create a blank 300x300 white image if the file doesn't exist
    img = np.ones((300, 300, 3), dtype=np.uint8) * 255
    print("Default image not found. Created a blank white image.")

# Display the image in a window
# NOTE: This will fail in headless environments like this one.
# cv2.imshow('Loaded Image', img)
# cv2.waitKey(0)  # Wait for a key press
# cv2.destroyAllWindows()  # Close the window

print("This is a basic image processing script saved with a random name.")
'''
with open(script_filename, 'w') as f:
    f.write(basic_script_content)

print(f"Script saved as {script_filename}")
