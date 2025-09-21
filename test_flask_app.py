import requests
import random
import os
import sys
import time

# Add the workspace directory to the path so we can import the Flask app
sys.path.append('/workspace')

# Import the Flask app
import flask_app_12345

# Create a test client
app = flask_app_12345.app
app.testing = True
client = app.test_client()

def test_home_route():
    """Test the home route returns JSON"""
    response = client.get('/')
    assert response.status_code == 200
    data = response.get_json()
    assert 'message' in data
    print("Home route test passed!")

def test_api_data_route():
    """Test the API data route returns JSON"""
    response = client.get('/api/data')
    assert response.status_code == 200
    data = response.get_json()
    assert 'message' in data
    assert 'status' in data
    assert 'data' in data
    print("API data route test passed!")
    print(f"Response data: {data}")

if __name__ == '__main__':
    print("Testing Flask application...")
    test_home_route()
    test_api_data_route()
    print("All tests passed!")