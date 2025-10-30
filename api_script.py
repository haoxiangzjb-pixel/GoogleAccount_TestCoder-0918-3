#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and demonstrates how to work with API responses.
"""

import requests
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"random_script_{random_chars}.py"

def fetch_api_data(url):
    """Fetch data from the provided API URL"""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def save_script_with_random_name():
    """Create and save this script with a random name"""
    # Fetch some data from a public API to demonstrate API usage
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    api_data = fetch_api_data(api_url)
    
    if api_data:
        print(f"Successfully fetched data from API: {api_data}")
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Content to save in the new file
    script_content = f'''#!/usr/bin/env python3
"""
Randomly generated Python script that calls a REST API
Filename: {random_filename}
"""

import requests
import json

def main():
    print("This is a randomly named Python script that calls a REST API")
    
    # Example API call
    url = "https://jsonplaceholder.typicode.com/posts/1"
    try:
        response = requests.get(url)
        response.raise_for_status()
        
        data = response.json()
        print(f"API Response: {{data}}")
        
        # Save response to a file
        with open("api_response.json", "w") as f:
            json.dump(data, f, indent=2)
        print("API response saved to api_response.json")
        
    except requests.exceptions.RequestException as e:
        print(f"Error: {{e}}")

if __name__ == "__main__":
    main()
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")
    return random_filename

if __name__ == "__main__":
    saved_filename = save_script_with_random_name()
    print(f"Created file: {saved_filename}")