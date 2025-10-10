import cv2
import numpy as np
import os

# Load an image from the current directory. Replace 'input_image.jpg' with your image file.
# For this example, we'll assume the image is named 'example.jpg'.
image_path = 'example.jpg'

# Check if the image file exists
if not os.path.exists(image_path):
    # If the specified image doesn't exist, create a simple placeholder image
    print(f"Image {image_path} not found. Creating a placeholder image.")
    placeholder = np.zeros((300, 300, 3), dtype=np.uint8)
    placeholder[:] = [255, 100, 0]  # Fill with blue color
    cv2.putText(placeholder, 'PLACEHOLDER', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    image = placeholder
    image_loaded = False
else:
    image = cv2.imread(image_path)
    if image is None:
        raise FileNotFoundError(f"Could not load image from {image_path}. Check the file path and format.")
    image_loaded = True



# Save the image (original or placeholder) to a new file with a random name
random_filename = f"processed_image_{np.random.randint(10000, 99999)}.jpg"
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")

if image_loaded:
    print(f"Successfully loaded and processed {image_path}.")
else:
    print(f"Processed a placeholder image as {image_path} was not found.")
