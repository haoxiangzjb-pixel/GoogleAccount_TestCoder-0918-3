import cv2
import uuid
import os

def load_display_save_image(input_path):
    # Load the image
    image = cv2.imread(input_path)
    
    # Check if image was loaded successfully
    if image is None:
        print(f"Error: Could not load image from {input_path}")
        return
    
    # In environments without display capabilities, we'll skip the display step
    # and only focus on loading and saving the image
    print("Loading and saving image. Display step skipped in this environment.")
    
    # Generate a random filename
    random_filename = str(uuid.uuid4()) + ".jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved as {random_filename}")
    else:
        print("Error: Could not save the image")

if __name__ == "__main__":
    # Use the sample image we created
    input_image_path = "sample_image.jpg"
    load_display_save_image(input_image_path)