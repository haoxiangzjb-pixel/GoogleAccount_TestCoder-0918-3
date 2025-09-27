import cv2
import numpy as np
import os

def main():
    # Load an image from the current directory. Assumes 'input.jpg' exists.
    image_path = 'input.jpg'
    if not os.path.exists(image_path):
        print(f"Image {image_path} not found. Creating a blank image instead.")
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 0, 0]  # Blue image
    else:
        img = cv2.imread(image_path)
        if img is None:
            print(f"Failed to load image {image_path}. Creating a blank image instead.")
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            img[:] = [0, 0, 255]  # Red image

    # Display the image in a window named 'Image'
    cv2.imshow('Image', img)
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window

    # Save the image (or the generated one) to a new file with a random name
    import random
    import string
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.jpg'
    cv2.imwrite(random_name, img)
    print(f"Image saved as {random_name}")

if __name__ == "__main__":
    main()
