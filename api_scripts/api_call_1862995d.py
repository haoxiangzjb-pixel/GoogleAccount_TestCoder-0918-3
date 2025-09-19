#!/usr/bin/env python3
"""
A Python script that demonstrates calling a REST API using the Requests library.
This script fetches data from the JSONPlaceholder API and displays it.
"""

import requests
import json


def fetch_posts():
    """Fetches a list of posts from the JSONPlaceholder API."""
    url = "https://jsonplaceholder.typicode.com/posts"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None


def fetch_user(user_id):
    """Fetches a specific user from the JSONPlaceholder API."""
    url = f"https://jsonplaceholder.typicode.com/users/{user_id}"
    
    try:
        response = requests.get(url)
        response.raise_for_status()
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None


def main():
    """Main function to demonstrate API calls."""
    print("Fetching posts from JSONPlaceholder API...")
    posts = fetch_posts()
    
    if posts:
        print(f"Successfully fetched {len(posts)} posts.")
        print("\\nFirst post title:", posts[0]['title'])
        print("First post body preview:", posts[0]['body'][:50] + "...")
        
        # Fetch the user associated with the first post
        user_id = posts[0]['userId']
        print(f"\\nFetching user information for user ID {user_id}...")
        user = fetch_user(user_id)
        
        if user:
            print("User name:", user['name'])
            print("User email:", user['email'])
    else:
        print("Failed to fetch posts.")


if __name__ == "__main__":
    main()