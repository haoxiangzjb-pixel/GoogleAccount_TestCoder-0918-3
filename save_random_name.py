import random
import string
import os

def save_script_to_random_file():
    """
    Reads the API script and saves it to a randomly named .py file
    """
    # Read the original API script
    with open('/workspace/api_script.py', 'r') as original_file:
        script_content = original_file.read()
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Save the script to the new file
    with open(f'/workspace/{random_filename}', 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to: /workspace/{random_filename}")
    return random_filename

if __name__ == "__main__":
    save_script_to_random_file()