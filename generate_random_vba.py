import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name with timestamp for uniqueness
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"macro_{random_string}_{timestamp}.vba"

def copy_vba_content_to_random_file():
    """Read the original VBA file and copy its content to a randomly named file"""
    # Read the original VBA macro content
    with open('/workspace/format_excel_sheet.vba', 'r') as original_file:
        vba_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_file_path = os.path.join('/workspace', random_filename)
    
    # Write the content to the new random file
    with open(random_file_path, 'w') as random_file:
        random_file.write(vba_content)
    
    print(f"VBA macro copied to randomly named file: {random_filename}")
    return random_file_path

if __name__ == "__main__":
    random_file_path = copy_vba_content_to_random_file()
    print(f"Randomly named VBA file created at: {random_file_path}")