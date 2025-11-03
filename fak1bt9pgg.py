import cv2
import numpy as np
import random
import string

def main():
    # Create a sample image
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw something to make it more interesting
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(image, 'OpenCV Demo', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Since we can't display in headless environment, we'll skip the display part
    # But we'll still save the image to demonstrate the functionality
    cv2.imwrite('demo_image.jpg', image)
    print("Image created and saved as 'demo_image.jpg'")

if __name__ == "__main__":
    main()
