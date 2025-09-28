import requests

# Script generated to fetch data from https://jsonplaceholder.typicode.com/posts/1
API_ENDPOINT = "https://jsonplaceholder.typicode.com/posts/1"

def get_data():
    response = requests.get(API_ENDPOINT)
    response.raise_for_status()
    return response.json()

if __name__ == "__main__":
    data = get_data()
    print(data)

