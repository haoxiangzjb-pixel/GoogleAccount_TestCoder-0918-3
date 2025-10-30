import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def process_image(input_path):
    """Load an image, display it, and save it with a random name."""
    # Load an image
    image = cv2.imread(input_path)
    
    if image is None:
        print(f"Error: Could not load image from {input_path}")
        return
    
    # Skip display in headless environments
    print("Loading and processing image...")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save the image")

def create_random_script():
    """Create the image processing script with a random .py filename."""
    # The content of our script
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def process_image(input_path):
    """Load an image, display it, and save it with a random name."""
    # Load an image
    image = cv2.imread(input_path)
    
    if image is None:
        print(f"Error: Could not load image from {input_path}")
        return
    
    # Skip display in headless environments
    print("Loading and processing image...")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save the image")

if __name__ == "__main__":
    # For this example, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_image[:] = [255, 100, 50]  # Blue color background
        cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(sample_image, 'TEST', (90, 170), cv2.FONT_HERSHEY_SIMPLEX, 2, (0, 0, 0), 3)
        cv2.imwrite(test_image_path, sample_image)
        print(f"Created test image: {test_image_path}")
    
    process_image(test_image_path)
'''
    
    # Generate a random .py filename
    random_script_name = generate_random_filename(".py")
    
    # Write the script content to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Created image processing script with random name: {random_script_name}")
    
    # Execute the newly created script
    import importlib.util
    spec = importlib.util.spec_from_file_location(random_script_name, random_script_name)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)

if __name__ == "__main__":
    # Create a sample image if it doesn't exist
    test_image_path = "test_image.jpg"
    
    if not os.path.exists(test_image_path):
        sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_image[:] = [255, 100, 50]  # Blue color background
        cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(sample_image, 'TEST', (90, 170), cv2.FONT_HERSHEY_SIMPLEX, 2, (0, 0, 0), 3)
        cv2.imwrite(test_image_path, sample_image)
        print(f"Created test image: {test_image_path}")
    
    # Create and run the script with random name
    create_random_script()