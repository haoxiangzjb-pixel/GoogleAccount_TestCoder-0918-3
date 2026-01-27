#!/usr/bin/env python3
"""
Script to insert a document into MongoDB using PyMongo.
"""

import pymongo
from datetime import datetime

def insert_document():
    """Connect to MongoDB and insert a sample document."""
    
    # Connect to MongoDB (default localhost:27017)
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create or select a database
    db = client["test_database"]
    
    # Create or select a collection
    collection = db["test_collection"]
    
    # Create a document to insert
    document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "created_at": datetime.now()
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted successfully with ID: {result.inserted_id}")
    
    # Verify the insertion by querying back
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"\nInserted document:")
    for key, value in inserted_doc.items():
        print(f"  {key}: {value}")
    
    # Close the connection
    client.close()

if __name__ == "__main__":
    try:
        insert_document()
    except pymongo.errors.ConnectionFailure as e:
        print(f"Error connecting to MongoDB: {e}")
        print("Please ensure MongoDB is running on localhost:27017")