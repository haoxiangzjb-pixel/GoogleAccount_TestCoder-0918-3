import requests
import random
import string

# Example: Fetching data from a public API
url = 'https://jsonplaceholder.typicode.com/posts/1'

try:
    response = requests.get(url)
    response.raise_for_status()  # Raise an exception for bad status codes

    # Get the response data
    data = response.json()

    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    print(f"Saving API response to {random_filename}")

    # Save the response data (or any processing logic) to the random .py file
    # Here, we save the raw JSON as a Python dictionary string for simplicity.
    with open(random_filename, 'w') as f:
        f.write(f"# Data retrieved from {url}\n")
        f.write(f"data = {repr(data)}\n")

    print("Script completed successfully.")

except requests.exceptions.RequestException as e:
    print(f"An error occurred while making the API request: {e}")
except IOError as e:
    print(f"An error occurred while writing the file: {e}")
