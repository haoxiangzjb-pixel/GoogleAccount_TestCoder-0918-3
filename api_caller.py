import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api_and_save(url, filename):
    """Call a REST API and save the response to a Python file"""
    try:
        # Make the API request
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Create Python script content
        script_content = f'''# API Response Data
# URL: {url}

import json

# Response data
response_data = {json.dumps(response.json(), indent=2)}

# Print the data
print("API Response:")
print(json.dumps(response_data, indent=2))
'''
        
        # Write to file
        with open(filename, 'w') as file:
            file.write(script_content)
            
        print(f"Successfully saved API response to {filename}")
        return filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error calling API: {e}")
        return None
    except Exception as e:
        print(f"Error saving file: {e}")
        return None

if __name__ == "__main__":
    # Example usage with a public API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    filename = generate_random_filename()
    
    print(f"Calling API: {api_url}")
    saved_file = call_rest_api_and_save(api_url, filename)
    
    if saved_file:
        print(f"Script saved as: {saved_file}")
        print("\\nTo run the generated script:")
        print(f"python {saved_file}")