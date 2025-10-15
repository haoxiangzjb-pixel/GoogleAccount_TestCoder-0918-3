import cv2
import numpy as np
import os

def is_headless():
    """Check if running in a headless environment"""
    return not os.environ.get('DISPLAY') and not os.environ.get('WAYLAND_DISPLAY')

def main():
    # Load and display image
    img = cv2.imread('sample_image.jpg')
    
    if img is None:
        print("Error: Could not load image")
        return
    
    # Print image info
    height, width, channels = img.shape
    print(f"Image loaded successfully: {width}x{height} pixels, {channels} channels")
    
    # Check if we're in a headless environment before trying to display
    if is_headless():
        print("Running in headless environment - skipping image display")
    else:
        try:
            cv2.imshow('Loaded Image', img)
            print("Displaying image. Press any key in the image window to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error as e:
            print(f"Could not display image: {e}")
            print("Image loaded but not displayed due to environment limitations")

if __name__ == "__main__":
    main()
