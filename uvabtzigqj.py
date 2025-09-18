import random
import string
from pymongo import MongoClient
from unittest.mock import Mock, patch
import sys

def generate_random_string(length=10):
    """Generate a random string of specified length"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def insert_document():
    """Insert a sample document into MongoDB"""
    try:
        # Connect to MongoDB (assuming local instance)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=2000)
        # Force a connection attempt
        client.server_info()
        
        # Access database and collection
        db = client['test_database']
        collection = db['test_collection']
        
        # Create a sample document
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "random_id": generate_random_string()
        }
        
        # Insert document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Retrieve and display the inserted document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Retrieved document: {inserted_doc}")
        
        # Close connection
        client.close()
        
    except Exception as e:
        print(f"Could not connect to MongoDB: {e}")
        print("Creating a mock demonstration instead:")
        
        # Mock version for demonstration
        mock_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "random_id": generate_random_string()
        }
        print(f"Mock document created: {mock_document}")
        print("In a real environment, this would be inserted into MongoDB")

if __name__ == "__main__":
    insert_document()