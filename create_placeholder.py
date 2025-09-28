import cv2
import numpy as np

# Create a simple placeholder image (a 512x512 RGB image with a gradient)
placeholder_image = np.zeros((512, 512, 3), dtype=np.uint8)
for i in range(512):
    placeholder_image[:, i] = [i % 256, (i + 85) % 256, (i + 170) % 256]

# Save the placeholder image
cv2.imwrite('/workspace/placeholder_image.jpg', placeholder_image)
print("Placeholder image created at /workspace/placeholder_image.jpg")