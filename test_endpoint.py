import requests
import json

# Define the URL for our FastAPI endpoint
url = "http://localhost:8000/submit"

# Define the data we want to send
data = {
    "name": "Jane Smith",
    "email": "jane@example.com",
    "message": "Testing the FastAPI endpoint"
}

# Set the headers
headers = {
    "Content-Type": "application/json"
}

# Make the POST request
response = requests.post(url, data=json.dumps(data), headers=headers)

# Print the response
print(f"Status Code: {response.status_code}")
print(f"Response Body: {response.json()}")