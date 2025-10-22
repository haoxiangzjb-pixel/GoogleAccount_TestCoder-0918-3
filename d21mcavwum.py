import cv2
import numpy as np

def create_and_save_image():
    # Create a sample image in memory
    img = np.zeros((250, 250, 3), dtype=np.uint8)
    img[:] = [0, 150, 255]  # Orange color background
    
    # Add some text
    cv2.putText(img, 'OpenCV Image', (30, 125), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("OpenCV image created in memory!")
    # In a real scenario with display available, you could show the image:
    # cv2.imshow('Created Image', img)
    # cv2.waitKey(0)
    # cv2.destroyAllWindows()

if __name__ == "__main__":
    create_and_save_image()
