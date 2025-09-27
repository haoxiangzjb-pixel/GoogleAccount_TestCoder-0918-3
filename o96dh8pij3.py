# This script was randomly generated
# It uses OpenCV to create, display, and interact with an image

import cv2
import numpy as np

image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 100, 0]

cv2.imshow("Image", image)
cv2.waitKey(0)
cv2.destroyAllWindows()
