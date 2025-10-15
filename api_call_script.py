#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and prints the response. This script is saved to a randomly named .py file
as requested.
"""

import requests
import random
import string

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Example API endpoint (JSONPlaceholder is a common test API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"

    try:
        print(f"Calling API: {api_url}")
        response = requests.get(api_url)
        response.raise_for_status()  # Raise an exception for bad status codes

        data = response.json()
        print("API call successful!")
        print(f"Response Data: {data}")

        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving script to randomly named file: {random_filename}")

        # Save this script's source code to the new random filename
        # In a real scenario, you might save different data here.
        # This example saves the current script's code as an illustration.
        with open(random_filename, 'w') as f:
            f.write('#!/usr/bin/env python3\n')
            f.write('import requests\n\n')
            f.write('api_url = "https://jsonplaceholder.typicode.com/posts/1"\n')
            f.write('response = requests.get(api_url)\n')
            f.write('print(response.json())\n')

        print(f"Script saved successfully to {random_filename}.")

    except requests.exceptions.RequestException as e:
        print(f"An error occurred during the API call: {e}")
    except IOError as e:
        print(f"An error occurred while writing the file: {e}")

if __name__ == "__main__":
    main()