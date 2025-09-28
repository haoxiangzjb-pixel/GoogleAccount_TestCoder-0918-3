import requests

# Script generated to call the API: https://jsonplaceholder.typicode.com/posts/1

def main():
    response = requests.get("https://jsonplaceholder.typicode.com/posts/1")
    
    if response.status_code == 200:
        data = response.json()
        print("API Response:")
        print(data)
        # Optionally, save the data to a file
        # with open("api_response.json", "w") as f:
        #     json.dump(data, f, indent=2)
    else:
        print(f"Error: Received status code {response.status_code}")

if __name__ == "__main__":
    main()
