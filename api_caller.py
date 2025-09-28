import requests
import random
import string

# Configuration
API_URL = "https://jsonplaceholder.typicode.com/posts/1"  # Example API endpoint
OUTPUT_DIR = "/workspace"

def generate_random_filename(length=8, prefix="api_script_", suffix=".py"):
    """Generates a random filename."""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=length))
    return f"{prefix}{random_chars}{suffix}"

def fetch_and_save_api_data(url, output_directory):
    """Fetches data from the API and saves the script used to get it."""
    try:
        print(f"Fetching data from: {url}")
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes

        # Example: Print the fetched data
        api_data = response.json()
        print("Fetched data:", api_data)

        # Generate a random filename
        filename = generate_random_filename()
        filepath = f"{output_directory}/{filename}"

        # Create the script content
        script_content = f'''import requests

# Script generated to fetch data from {url}
API_ENDPOINT = "{url}"

def get_data():
    response = requests.get(API_ENDPOINT)
    response.raise_for_status()
    return response.json()

if __name__ == "__main__":
    data = get_data()
    print(data)

'''
        # Write the script content to the randomly named file
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(script_content)

        print(f"Script successfully saved to: {filepath}")
        return filepath

    except requests.exceptions.RequestException as e:
        print(f"An error occurred while fetching data: {e}")
        return None
    except IOError as e:
        print(f"An error occurred while writing the file: {e}")
        return None

if __name__ == "__main__":
    saved_file_path = fetch_and_save_api_data(API_URL, OUTPUT_DIR)
    if saved_file_path:
        print(f"The script to call the API has been saved as '{saved_file_path}'.")
