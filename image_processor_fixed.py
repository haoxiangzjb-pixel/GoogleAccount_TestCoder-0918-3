import cv2
import numpy as np
import os

# Load an image from the current directory
image_path = 'sample_image.jpg' # Assuming an image exists with this name
image = cv2.imread(image_path)

if image is None:
    # Create a blank image if the file is not found
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1) # Draw a green square
    cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Display the image in a window
cv2.imshow('Loaded Image', image)
cv2.waitKey(0) # Wait for a key press
cv2.destroyAllWindows() # Close the window

# Generate a random filename for the Python script
random_filename = f"image_script_{os.getpid()}.py"

# Save this script as the random filename
with open(random_filename, 'w') as f:
    f.write('# This script was generated dynamically\\n')
    f.write('# It loads an image, displays it, and saves itself with a random name\\n\\n')
    f.write('import cv2\\n')
    f.write('import numpy as np\\n')
    f.write('import os\\n\\n')
    f.write('# Load an image from the current directory\\n')
    f.write("image_path = 'sample_image.jpg' # Assuming an image exists with this name\\n")
    f.write('image = cv2.imread(image_path)\\n\\n')
    f.write('if image is None:\\\\n')
    f.write('    # Create a blank image if the file is not found\\\\n')
    f.write('    image = np.zeros((300, 300, 3), dtype=np.uint8)\\\\n')
    f.write('    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1) # Draw a green square\\\\n')
    f.write("    cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)\\\\n\\\\n")
    f.write('# Display the image in a window\\\\n')
    f.write("cv2.imshow('Loaded Image', image)\\\\n")
    f.write('cv2.waitKey(0) # Wait for a key press\\\\n')
    f.write('cv2.destroyAllWindows() # Close the window\\n')

print(f"Script saved as {random_filename}")