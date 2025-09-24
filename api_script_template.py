import requests
import json
import os
import random
import string

def call_api_and_save():
    # Example API endpoint (JSONPlaceholder for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"

    try:
        # Make the GET request
        response = requests.get(api_url)
        response.raise_for_status()  # Raise an exception for bad status codes

        # Parse the JSON response
        data = response.json()

        # Generate a random filename
        random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
        filepath = os.path.join('/workspace', random_name)

        # Write the response data to the random file as a Python dictionary
        with open(filepath, 'w') as f:
            f.write(f"# Data retrieved from {api_url}\n")
            f.write("api_response = ")
            f.write(json.dumps(data, indent=2))
            f.write("\n")

        print(f"API call successful. Data saved to {filepath}")

    except requests.exceptions.RequestException as e:
        print(f"An error occurred during the API call: {e}")
    except IOError as e:
        print(f"An error occurred while writing the file: {e}")

if __name__ == "__main__":
    call_api_and_save()
