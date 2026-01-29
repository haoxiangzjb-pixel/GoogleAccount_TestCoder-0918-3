#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB.
"""
from pymongo import MongoClient

def main():
    # Connect to MongoDB (default local instance)
    client = MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=5000)
    
    # Select database and collection
    db = client["mydatabase"]
    collection = db["mycollection"]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "created_at": "2026-01-30"
    }
    
    try:
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
    except Exception as e:
        print(f"Error: {e}")
        print("Make sure MongoDB is running on localhost:27017")

if __name__ == "__main__":
    main()
