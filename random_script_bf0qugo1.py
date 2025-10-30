#!/usr/bin/env python3
"""
Randomly generated Python script that calls a REST API
Filename: random_script_bf0qugo1.py
"""

import requests
import json

def main():
    print("This is a randomly named Python script that calls a REST API")
    
    # Example API call
    url = "https://jsonplaceholder.typicode.com/posts/1"
    try:
        response = requests.get(url)
        response.raise_for_status()
        
        data = response.json()
        print(f"API Response: {data}")
        
        # Save response to a file
        with open("api_response.json", "w") as f:
            json.dump(data, f, indent=2)
        print("API response saved to api_response.json")
        
    except requests.exceptions.RequestException as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    main()
