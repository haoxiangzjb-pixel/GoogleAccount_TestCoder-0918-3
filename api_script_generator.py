import os
import random
import string
import requests

def generate_random_filename(length=8, prefix="api_call_", suffix=".py"):
    """Generates a random filename."""
    random_chars = ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(length))
    return f"{prefix}{random_chars}{suffix}"

def create_api_script(api_url, output_filename):
    """Creates a Python script that calls the API and saves the response."""
    script_content = f'''import requests

def main():
    url = "{api_url}"
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        data = response.json()
        print("API Response:")
        print(data)
        # Optionally, save the data to a file
        with open("api_response.json", "w", encoding="utf-8") as f:
            f.write(response.text)
        print("\\nResponse saved to api_response.json")

    except requests.exceptions.RequestException as e:
        print(f"An error occurred while calling the API: {{e}}")
    except ValueError: # Includes JSONDecodeError
        print("Error: The response is not valid JSON.")

if __name__ == "__main__":
    main()
'''
    with open(output_filename, 'w', encoding='utf-8') as f:
        f.write(script_content)
    print(f"Script created: {output_filename}")

if __name__ == "__main__":
    # Example API URL, replace with your desired API
    API_URL = "https://jsonplaceholder.typicode.com/posts/1"
    random_filename = generate_random_filename()
    create_api_script(API_URL, random_filename)