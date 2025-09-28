import requests
import random
import string
import os

# Example API: JSONPlaceholder
url = "https://jsonplaceholder.typicode.com/posts/1"

# Make the GET request
response = requests.get(url)

# Check if the request was successful
if response.status_code == 200:
    data = response.json()
    print("Data retrieved successfully:")
    print(data)
else:
    print(f"Failed to retrieve data. Status code: {response.status_code}")

# Generate a random filename
random_filename = "api_output_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"

# Get the source code of the current script
source_code = '''import requests
import random
import string
import os

# Example API: JSONPlaceholder
url = "https://jsonplaceholder.typicode.com/posts/1"

# Make the GET request
response = requests.get(url)

# Check if the request was successful
if response.status_code == 200:
    data = response.json()
    print("Data retrieved successfully:")
    print(data)
else:
    print(f"Failed to retrieve data. Status code: {response.status_code}")

# Generate a random filename
random_filename = "api_output_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"

# Get the source code of the current script
source_code = """PUT THE SOURCE CODE HERE"""
# Write the source code to the new file
with open(random_filename, 'w') as f:
    f.write(source_code)

print(f"Script source code saved to {random_filename}')
'''

# Write the source code to the new file
with open(random_filename, 'w') as f:
    f.write(source_code)

print(f"Script source code saved to {random_filename}")