import os
import random
import string

def generate_random_vba_filename():
    # Generate a random name with 10 characters
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.vba"

def copy_vba_file_with_random_name():
    # Read the original VBA macro
    with open('/workspace/format_excel_macro.bas', 'r') as source_file:
        vba_content = source_file.read()
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the content to the new file
    with open(random_filepath, 'w') as dest_file:
        dest_file.write(vba_content)
    
    print(f"VBA macro saved to: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    filepath = copy_vba_file_with_random_name()
    print(f"Successfully created: {filepath}")