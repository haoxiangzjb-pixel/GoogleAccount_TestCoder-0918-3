import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image for demonstration (since we don't know if a specific image exists)
    # In a real scenario, you would load an existing image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    print("Created a sample image...")
    
    # Since we're in a headless environment, we won't attempt to display the image
    print("Skipping image display in headless environment")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image with a proper extension
    image_random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    
    cv2.imwrite(image_random_name, sample_image)
    print(f"Image saved as: {image_random_name}")
    
    # Now let's create a Python script file with a random name that demonstrates OpenCV functionality
    script_content = '''import cv2
import numpy as np
import random
import string

def load_and_process_image(image_path):
    """Load an image, display its info, and save it"""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is not None:
        print("Image loaded successfully with shape: " + str(img.shape))
        
        # In a headless environment, skip display
        print("Skipping image display in headless environment")
        
        # Save the image with a new name
        import os
        name, ext = os.path.splitext(image_path)
        random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ext
        cv2.imwrite(random_name, img)
        print("Image saved as: " + random_name)
    else:
        print("Could not load image")

# Example usage
# Since we don't have a specific image in this context, we'll create one
sample_img = np.zeros((200, 200, 3), dtype=np.uint8)
sample_img[:] = [100, 150, 200]  # Light blue color background
cv2.rectangle(sample_img, (50, 50), (150, 150), (0, 255, 0), 2)
random_img_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
cv2.imwrite(random_img_name, sample_img)
print("Created sample image: " + random_img_name)

# Process the created image
load_and_process_image(random_img_name)
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as: {random_filename}")

if __name__ == "__main__":
    main()