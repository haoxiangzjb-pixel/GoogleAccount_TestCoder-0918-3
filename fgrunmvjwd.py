#!/usr/bin/env python3
"""
A Python script that demonstrates calling a REST API using the Requests library.
This example fetches data from the JSONPlaceholder API.
"""

import requests
import json


def fetch_posts():
    """Fetches posts from JSONPlaceholder API and prints the first one."""
    url = "https://jsonplaceholder.typicode.com/posts"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Parse JSON response
        posts = response.json()
        
        print(f"Successfully fetched {len(posts)} posts.")
        print("First post:")
        print(json.dumps(posts[0], indent=2))
        
        return posts
        
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data: {e}")
        return None


def fetch_user(user_id):
    """Fetches a specific user by ID from JSONPlaceholder API."""
    url = f"https://jsonplaceholder.typicode.com/users/{user_id}"
    
    try:
        response = requests.get(url)
        response.raise_for_status()
        user = response.json()
        
        print(f"\nUser details for ID {user_id}:")
        print(f"Name: {user['name']}")
        print(f"Email: {user['email']}")
        print(f"Company: {user['company']['name']}")
        
        return user
        
    except requests.exceptions.RequestException as e:
        print(f"Error fetching user data: {e}")
        return None


def create_post():
    """Creates a new post using the JSONPlaceholder API."""
    url = "https://jsonplaceholder.typicode.com/posts"
    
    # Sample data for the new post
    new_post = {
        "title": "A sample post",
        "body": "This is the body of the sample post.",
        "userId": 1
    }
    
    try:
        # Make a POST request to create a new post
        response = requests.post(url, json=new_post)
        response.raise_for_status()
        
        created_post = response.json()
        
        print("\nCreated new post:")
        print(json.dumps(created_post, indent=2))
        
        return created_post
        
    except requests.exceptions.RequestException as e:
        print(f"Error creating post: {e}")
        return None


def main():
    """Main function to demonstrate different API calls."""
    print("REST API Demo with Python Requests Library")
    print("=" * 40)
    
    # Fetch all posts
    posts = fetch_posts()
    
    # Fetch a specific user
    if posts:
        user_id = posts[0]["userId"]
        fetch_user(user_id)
    
    # Create a new post
    create_post()


if __name__ == "__main__":
    main()