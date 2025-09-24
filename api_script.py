import requests
import json
import random
import string

# Configuration
API_URL = "https://jsonplaceholder.typicode.com/posts/1"  # Example API endpoint
OUTPUT_DIR = "/workspace"

def generate_random_filename(length=8, prefix="api_output_", suffix=".json"):
    """Generates a random filename."""
    random_chars = ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(length))
    return f"{prefix}{random_chars}{suffix}"

def fetch_and_save_api_data(url, output_directory):
    """Fetches data from a REST API and saves it to a randomly named JSON file."""
    try:
        print(f"Fetching data from: {url}")
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses (4xx or 5xx)

        data = response.json()

        random_filename = generate_random_filename()
        full_path = f"{output_directory}/{random_filename}"

        with open(full_path, 'w', encoding='utf-8') as f:
            json.dump(data, f, indent=4)

        print(f"Data successfully fetched and saved to: {full_path}")
        return full_path

    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
    except json.JSONDecodeError as e:
        print(f"An error occurred while decoding the JSON response: {e}")
    except IOError as e:
        print(f"An error occurred while writing the file: {e}")
    except Exception as e:
        print(f"An unexpected error occurred: {e}")

if __name__ == "__main__":
    saved_file_path = fetch_and_save_api_data(API_URL, OUTPUT_DIR)
    if saved_file_path:
        print(f"Script completed. Output file: {saved_file_path}")
    else:
        print("Script failed to save the API data.")
