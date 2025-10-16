import cv2
import numpy as np

# Load and process an image
# Create a sample image
sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
sample_image[:] = [255, 100, 50]  # Blue tinted background
cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the image
cv2.imwrite('sample_image_output_from_random_file.png', sample_image)
print("Image processed and saved from randomly named file: image_display_20251016_133212_o9pnyvsx.py")
