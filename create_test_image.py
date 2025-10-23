import cv2
import numpy as np

# Create a simple test image
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 255, 255]  # White background

# Draw a blue circle
cv2.circle(img, (150, 150), 100, (255, 0, 0), -1)

# Add text
cv2.putText(img, 'Test Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)

# Save the image
cv2.imwrite('test_image.jpg', img)
print("Test image created successfully!")