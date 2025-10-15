#!/usr/bin/env python3
import requests

api_url = "https://jsonplaceholder.typicode.com/posts/1"
response = requests.get(api_url)
print(response.json())
