import requests
import json
import secrets
import string

def generate_random_filename(length=10):
    """Generate a random filename with .json extension"""
    characters = string.ascii_letters + string.digits
    random_string = ''.join(secrets.choice(characters) for _ in range(length))
    return f"{random_string}.json"

def fetch_data_from_api(url, method='GET', data=None, headers=None):
    """
    Fetch data from a REST API endpoint
    
    Args:
        url (str): The API endpoint URL
        method (str): HTTP method (GET, POST, PUT, DELETE)
        data (dict): Data to send with the request
        headers (dict): Headers to send with the request
    
    Returns:
        dict: The JSON response from the API
    """
    try:
        # Set default headers if none provided
        if headers is None:
            headers = {'Content-Type': 'application/json'}
        
        # Make the appropriate request based on method
        if method.upper() == 'GET':
            response = requests.get(url, headers=headers)
        elif method.upper() == 'POST':
            response = requests.post(url, json=data, headers=headers)
        elif method.upper() == 'PUT':
            response = requests.put(url, json=data, headers=headers)
        elif method.upper() == 'DELETE':
            response = requests.delete(url, headers=headers)
        else:
            raise ValueError(f"Unsupported HTTP method: {method}")
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Return the JSON data if available, otherwise return status info
        try:
            return response.json()
        except json.JSONDecodeError:
            return {"status_code": response.status_code, "message": "Request successful but no JSON response"}
    
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def save_response_to_file(data, filename=None):
    """Save API response data to a JSON file"""
    if filename is None:
        filename = generate_random_filename()
    
    try:
        with open(filename, 'w') as f:
            json.dump(data, f, indent=2)
        print(f"Data saved to {filename}")
        return filename
    except Exception as e:
        print(f"Error saving data to file: {e}")
        return None

def main():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    # Fetch data from the API
    data = fetch_data_from_api(api_url)
    
    if data:
        print("Successfully fetched data from API:")
        print(json.dumps(data, indent=2))
        
        # Save the response to a randomly named file
        filename = save_response_to_file(data)
        if filename:
            print(f"Response saved to file: {filename}")
    else:
        print("Failed to fetch data from API")

if __name__ == "__main__":
    main()