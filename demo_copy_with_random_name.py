#!/usr/bin/env python3
"""
Python script to demonstrate copying a file with a random name
This replicates the functionality of the Ansible task
"""
import shutil
import random
import string
import os

def generate_random_filename(length=10, extension=".txt"):
    """Generate a random filename with specified length and extension"""
    random_chars = ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(length))
    return random_chars + extension

def copy_file_with_random_name(source_file, dest_dir="/tmp"):
    """Copy a file with a random name to destination directory"""
    # Generate random filename
    random_filename = generate_random_filename()
    dest_path = os.path.join(dest_dir, random_filename)
    
    # Copy the file
    shutil.copy2(source_file, dest_path)
    
    print(f"File copied from '{source_file}' to '{dest_path}'")
    return dest_path

if __name__ == "__main__":
    source = "source_file.txt"
    if os.path.exists(source):
        copied_file_path = copy_file_with_random_name(source)
        print(f"Successfully copied file with random name: {copied_file_path}")
    else:
        print(f"Source file '{source}' does not exist.")