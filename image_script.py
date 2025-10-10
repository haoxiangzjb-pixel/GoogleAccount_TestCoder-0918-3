import cv2
import numpy as np
import os

# Load an image from file
# For this example, we'll create a simple synthetic image if a file isn't provided.
# In a real scenario, you would specify the path to an existing image file.
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = (255, 0, 0)  # Fill the image with blue color

# Draw a circle to make it more interesting
cv2.circle(image, (150, 150), 100, (0, 255, 0), -1)

# Print a message indicating the image was processed
print("Image processed successfully.")

# Save the image to a file with a random name
random_filename = f"output_image_{np.random.randint(10000, 99999)}.png"
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")
