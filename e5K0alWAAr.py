import cv2
import numpy as np

# Create the same sample image
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 100, 50]  # Orange background
cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
cv2.putText(image, 'OpenCV Image', (70, 150), 
            cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

print("Image recreated from script!")
print("Image shape:", image.shape)
print("Image dtype:", image.dtype)

# Save the image
random_filename = 'vS6Xd19v7J.jpg'
cv2.imwrite(random_filename, image)
print("Image saved as:", random_filename)
