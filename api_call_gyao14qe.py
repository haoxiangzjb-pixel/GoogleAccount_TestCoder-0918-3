import requests

def main():
    url = "https://jsonplaceholder.typicode.com/posts/1"
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        data = response.json()
        print("API Response:")
        print(data)
        # Optionally, save the data to a file
        with open("api_response.json", "w", encoding="utf-8") as f:
            f.write(response.text)
        print("\nResponse saved to api_response.json")

    except requests.exceptions.RequestException as e:
        print(f"An error occurred while calling the API: {e}")
    except ValueError: # Includes JSONDecodeError
        print("Error: The response is not valid JSON.")

if __name__ == "__main__":
    main()
