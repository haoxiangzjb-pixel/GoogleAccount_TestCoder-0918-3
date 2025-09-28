import requests
import random
import string

def generate_random_filename(length=10):
    """Generates a random filename with a .py extension."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(length))
    return f"{random_string}.py"

def fetch_and_save_api_data(url, output_filename):
    """Fetches data from a REST API and saves the script to a file."""
    api_call_script = f'''import requests

# Script generated to call the API: {url}

def main():
    response = requests.get("{url}")
    
    if response.status_code == 200:
        data = response.json()
        print("API Response:")
        print(data)
        # Optionally, save the data to a file
        # with open("api_response.json", "w") as f:
        #     json.dump(data, f, indent=2)
    else:
        print(f"Error: Received status code {{response.status_code}}")

if __name__ == "__main__":
    main()
'''

    with open(output_filename, 'w') as f:
        f.write(api_call_script)

    print(f"Python script to call the API has been saved to {output_filename}")

# --- Main Execution ---
if __name__ == "__main__":
    API_URL = "https://jsonplaceholder.typicode.com/posts/1"  # Example API
    random_filename = generate_random_filename()
    fetch_and_save_api_data(API_URL, random_filename)
