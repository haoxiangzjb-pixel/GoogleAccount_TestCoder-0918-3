import cv2
import numpy as np
import os

def load_and_save_image(image_path, output_dir='.'):
    """
    Loads an image, displays it, and saves a copy with a random name.

    Args:
        image_path (str): Path to the input image.
        output_dir (str): Directory to save the output image. Defaults to current directory.

    Returns:
        str: Path to the saved image, or None if failed.
    """
    # Load the image
    img = cv2.imread(image_path)

    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return None

    # Display the image
    cv2.imshow('Loaded Image', img)
    print("Displaying image. Press any key on the image window to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows() # Close the image window

    # Generate a random filename
    random_name = f"processed_image_{np.random.randint(10000, 99999)}.png"
    output_path = os.path.join(output_dir, random_name)

    # Save the image
    success = cv2.imwrite(output_path, img)
    if success:
        print(f"Image saved successfully as {output_path}")
        return output_path
    else:
        print("Error: Could not save the image.")
        return None

if __name__ == "__main__":
    # Example usage
    input_image_path = 'path/to/your/input_image.jpg'  # Replace with your image path
    output_directory = '.'  # Replace with your desired output directory

    saved_path = load_and_save_image(input_image_path, output_directory)
    if saved_path:
        print(f"Final output file: {saved_path}")
