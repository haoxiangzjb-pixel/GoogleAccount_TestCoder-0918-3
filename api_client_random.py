import requests
import json

def fetch_data_from_api(url):
    """
    Fetch data from a REST API endpoint
    
    Args:
        url (str): The API endpoint URL
    
    Returns:
        dict: The JSON response from the API
    """
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Return the JSON data
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def main():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    # Fetch data from the API
    data = fetch_data_from_api(api_url)
    
    if data:
        print("Successfully fetched data from API:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to fetch data from API")

if __name__ == "__main__":
    main()