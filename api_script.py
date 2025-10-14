import requests
import json

# Example API call using requests
def fetch_data_from_api(url):
  """
  Fetches data from a given API endpoint and saves the response to a file.
  """
  try:
    response = requests.get(url)
    response.raise_for_status()  # Raise an exception for bad status codes (4xx or 5xx)

    # Print the status code and a snippet of the response
    print(f"API call successful! Status Code: {response.status_code}")
    print(f"Response (first 200 chars): {response.text[:200]}...")

    # Save the full response to a file
    filename = "api_response.json"
    with open(filename, 'w', encoding='utf-8') as f:
      json.dump(response.json(), f, indent=4)

    print(f"Full response saved to {filename}")

  except requests.exceptions.RequestException as e:
    print(f"An error occurred during the API call: {e}")
  except json.JSONDecodeError:
    print("Error: The response is not valid JSON and cannot be saved as such.")
  except Exception as e:
    print(f"An unexpected error occurred: {e}")

# Example usage: Call a public API
if __name__ == "__main__":
  api_url = "https://jsonplaceholder.typicode.com/posts/1"
  fetch_data_from_api(api_url)
