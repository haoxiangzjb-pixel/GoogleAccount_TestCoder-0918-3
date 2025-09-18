import cv2
import numpy as np
import uuid
import os

# Create a sample image (black background with a colored rectangle and text)
image = np.zeros((400, 600, 3), dtype=np.uint8)

# Draw a red rectangle
cv2.rectangle(image, (50, 50), (550, 350), (0, 0, 255), -1)

# Draw a yellow circle
cv2.circle(image, (300, 200), 100, (0, 255, 255), -1)

# Add some text
cv2.putText(image, 'OpenCV Example', (130, 200), 
            cv2.FONT_HERSHEY_SIMPLEX, 2, (255, 255, 255), 3)

# Generate a random filename
random_filename = f"image_{uuid.uuid4().hex[:8]}.jpg"

# Save the image
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")

# Try to display the image (will fail in headless environment)
try:
    # Check if we're in a headless environment
    if os.name == 'posix' and 'DISPLAY' not in os.environ:
        print("Running in headless environment, skipping image display.")
    else:
        # Display the image
        cv2.imshow('OpenCV Example', image)
        # Wait for a key press and then close the window
        print("Press any key in the image window to close...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
except Exception as e:
    print(f"Could not display image: {e}")

# Verify the file was saved
if os.path.exists(random_filename):
    print(f"File {random_filename} successfully saved.")
else:
    print(f"Error: File {random_filename} was not saved.")