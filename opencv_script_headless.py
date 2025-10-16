import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue, Green, Red - a nice orange color
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'OpenCV Image', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    print("Image created successfully.")
    
    # Generate a random filename for saving the image
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, sample_image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save image")
        return
    
    # Now create a Python script with a random name that contains code to recreate this image
    py_random_name = generate_random_filename(".py")
    
    # Create a Python script that recreates this image
    script_content = f'''import cv2
import numpy as np

# Create the same sample image
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 100, 50]  # Orange background
cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
cv2.putText(image, 'OpenCV Image', (70, 150), 
            cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

print("Image recreated from script!")
print("Image shape:", image.shape)
print("Image dtype:", image.dtype)

# Save the image
random_filename = '{generate_random_filename(".jpg")}'
cv2.imwrite(random_filename, image)
print("Image saved as:", random_filename)
'''
    
    with open(py_random_name, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as: {py_random_name}")

if __name__ == "__main__":
    main()