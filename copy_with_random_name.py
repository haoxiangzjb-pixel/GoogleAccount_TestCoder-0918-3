#!/usr/bin/env python3
"""
Script to copy a file with a random name - simulating the Ansible task
"""
import os
import shutil
import uuid

def copy_file_with_random_name(src_file, dest_dir="."):
    """
    Copy a file with a random name
    """
    # Generate a random filename
    random_name = f"random_file_{str(uuid.uuid4())[:8]}.txt"
    dest_path = os.path.join(dest_dir, random_name)
    
    # Copy the file
    shutil.copy2(src_file, dest_path)
    
    return dest_path

# Example usage
if __name__ == "__main__":
    source_file = "/workspace/source_file.txt"
    copied_file = copy_file_with_random_name(source_file, "/workspace/")
    print(f"File copied to: {copied_file}")