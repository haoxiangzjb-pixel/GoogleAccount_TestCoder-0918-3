#!/usr/bin/env python3
"""
A Python script to call a REST API using the Requests library
and save the response to a file.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_string}.py"

def call_api_and_save():
    """Calls a REST API and saves the response to a randomly named .py file."""
    # Example API endpoint (JSONPlaceholder)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"

    try:
        # Make the GET request
        response = requests.get(api_url)
        response.raise_for_status()  # Raise an exception for bad status codes

        # Get the data from the response
        data = response.json()

        # Generate a random filename
        filename = generate_random_filename()

        # Save the data to the randomly named file
        with open(filename, 'w', encoding='utf-8') as f:
            json.dump(data, f, indent=2)

        print(f"API response saved to {filename}")

    except requests.exceptions.RequestException as e:
        print(f"An error occurred while calling the API: {e}")
    except IOError as e:
        print(f"An error occurred while writing the file: {e}")

if __name__ == "__main__":
    call_api_and_save()
