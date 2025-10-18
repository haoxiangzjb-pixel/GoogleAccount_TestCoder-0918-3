import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def process_and_save_image(input_path):
    # Load an image
    image = cv2.imread(input_path)
    
    if image is None:
        print(f"Error: Could not load image from {input_path}")
        return
    
    # Print image info
    height, width, channels = image.shape
    print(f"Image loaded successfully: {width}x{height} pixels, {channels} channels")
    
    # Generate a random filename with .py extension as requested
    random_filename = generate_random_filename(".py")
    
    # For this implementation, we'll save the image as a Python script that can recreate the image
    # This creates a .py file containing the image data
    with open(random_filename, 'w') as f:
        f.write("# Generated Python script containing image data\n")
        f.write("import cv2\n")
        f.write("import numpy as np\n\n")
        f.write(f"# Image dimensions: {width}x{height}, {channels} channels\n")
        f.write(f"image_data = np.array({image.tolist()}, dtype=np.uint8)\n\n")
        f.write("if __name__ == '__main__':\n")
        f.write("    # Display the image\n")
        f.write("    cv2.imshow('Reconstructed Image', image_data)\n")
        f.write("    print('Press any key to close the image window...')\n")
        f.write("    cv2.waitKey(0)\n")
        f.write("    cv2.destroyAllWindows()\n")
        f.write("    # Optionally save the image to a standard format too\n")
        f.write("    output_name = image_data.tobytes()[:10].hex() + '.jpg'\n")
        f.write("    cv2.imwrite(output_name, image_data)\n")
    
    print(f"Image data saved to Python script: {random_filename}")

# Example usage - we'll create a simple image if no input is provided
if __name__ == "__main__":
    # Create a sample image if no image exists
    sample_image_path = "sample_image.jpg"
    
    # Create a simple colored image
    sample_image = np.zeros((200, 200, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue, Green, Red
    
    # Add some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (150, 150), (0, 255, 0), 2)
    cv2.circle(sample_image, (100, 100), 30, (0, 0, 255), -1)
    
    # Save the sample image
    cv2.imwrite(sample_image_path, sample_image)
    
    # Process the sample image and save as a .py file
    process_and_save_image(sample_image_path)