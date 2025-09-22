#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection
"""
from pymongo import MongoClient
import random
import string

def generate_random_data():
    """Generate random data for our document"""
    return {
        "name": "".join(random.choices(string.ascii_letters, k=10)),
        "age": random.randint(18, 80),
        "email": "".join(random.choices(string.ascii_lowercase, k=8)) + "@example.com"
    }

def main():
    # Connect to MongoDB (assuming it's running locally on default port)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Access database (it will be created if it doesn't exist)
    db = client['test_database']
    
    # Access collection (it will be created if it doesn't exist)
    collection = db['users']
    
    # Generate random document data
    document = generate_random_data()
    
    # Insert the document
    result = collection.insert_one(document)
    
    # Print result
    print(f"Inserted document with ID: {result.inserted_id}")
    print(f"Document content: {document}")
    
    # Close the connection
    client.close()

if __name__ == "__main__":
    main()