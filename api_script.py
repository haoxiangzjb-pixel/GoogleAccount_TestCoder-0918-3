import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and save the response to a file
    """
    # Example API - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:", response.json())
            
            # Generate a random filename
            random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
            print(f"Saving response to: {random_filename}")
            
            # Save the response data to the randomly named file
            with open(random_filename, 'w') as file:
                file.write("# API Response Data\n")
                file.write("api_response = " + json.dumps(response.json(), indent=2))
                file.write("\n\n# End of API response\n")
                
            print(f"Data saved to {random_filename}")
            return random_filename
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()