import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"macro_{random_string}.vba"

def copy_vba_with_random_name():
    """Copy the original VBA file with a random name"""
    # Original VBA file
    original_file = "format_excel_sheet.vba"
    original_path = f"/workspace/{original_file}"
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    random_path = f"/workspace/{random_filename}"
    
    # Copy the file with the random name
    shutil.copy2(original_path, random_path)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    copy_vba_with_random_name()