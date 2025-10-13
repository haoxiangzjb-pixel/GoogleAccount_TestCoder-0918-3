import requests
import json

def call_api_and_save(url, output_filename):
  """
  Calls a REST API, retrieves the response, and saves it to a file.

  Args:
    url: The URL of the REST API endpoint.
    output_filename: The name of the file to save the response to.
  """
  try:
    response = requests.get(url)
    response.raise_for_status()  # Raise an exception for bad status codes (4xx or 5xx)

    # Assuming the API returns JSON data
    data = response.json()

    with open(output_filename, 'w', encoding='utf-8') as f:
      json.dump(data, f, indent=2)

    print(f"API response saved to {output_filename}")

  except requests.exceptions.RequestException as e:
    print(f"An error occurred while making the API request: {e}")
  except json.JSONDecodeError as e:
    print(f"An error occurred while parsing the JSON response: {e}")
  except IOError as e:
    print(f"An error occurred while writing the file: {e}")

if __name__ == "__main__":
  # Example API: JSONPlaceholder
  api_url = "https://jsonplaceholder.typicode.com/posts/1"
  filename = "api_response.json" # This will be replaced by the caller
  call_api_and_save(api_url, filename)
