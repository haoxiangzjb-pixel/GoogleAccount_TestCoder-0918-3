import cv2
import numpy as np
import uuid
import os

# Create a sample image (black background with a colored rectangle)
def create_sample_image():
    # Create a black image (300x300 pixels, 3 color channels)
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    
    # Draw a blue rectangle
    cv2.rectangle(image, (50, 50), (250, 250), (255, 0, 0), -1)  # Blue in BGR
    
    # Draw a green circle
    cv2.circle(image, (150, 150), 50, (0, 255, 0), -1)  # Green in BGR
    
    # Add some text
    cv2.putText(image, 'OpenCV Demo', (70, 30), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (0, 0, 255), 2)
    
    return image

# Main function
def main():
    # Create a sample image
    img = create_sample_image()
    
    # Generate a random filename
    random_filename = f"image_{uuid.uuid4().hex[:8]}.jpg"
    
    # Save the image
    cv2.imwrite(random_filename, img)
    print(f"Image saved as {random_filename}")
    
    # Verify the file was saved
    if os.path.exists(random_filename):
        print(f"File {random_filename} successfully saved!")
    else:
        print("Error saving the file.")

if __name__ == "__main__":
    try:
        main()
    except Exception as e:
        print(f"An error occurred: {e}")