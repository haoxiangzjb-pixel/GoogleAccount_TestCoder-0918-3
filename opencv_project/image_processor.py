import cv2
import numpy as np
import uuid
import os

# Create a simple image (black background with a white rectangle)
def create_sample_image():
    # Create a black image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    
    # Draw a white rectangle
    cv2.rectangle(img, (50, 50), (250, 250), (255, 255, 255), -1)
    
    # Save the image
    cv2.imwrite('sample_image.png', img)
    print("Sample image created: sample_image.png")
    return img

# Load an image
def load_image(image_path):
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    print("Image loaded successfully")
    return img

# Save image with a random name
def save_with_random_name(img):
    # Generate a random filename
    random_filename = str(uuid.uuid4()) + '.png'
    
    # Save the image
    cv2.imwrite(random_filename, img)
    print(f"Image saved with random name: {random_filename}")
    return random_filename

# Main function
def main():
    # Create a sample image
    sample_img = create_sample_image()
    
    # Load the image
    loaded_img = load_image('sample_image.png')
    
    if loaded_img is not None:
        # Save with random name
        random_name = save_with_random_name(loaded_img)
        
        # Clean up the sample image
        if os.path.exists('sample_image.png'):
            os.remove('sample_image.png')
            print("Cleaned up sample image")

if __name__ == "__main__":
    main()