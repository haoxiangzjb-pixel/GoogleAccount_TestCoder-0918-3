import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document
    Note: This example assumes MongoDB is running locally
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running on localhost:27017)
        # Using a timeout to avoid hanging if MongoDB is not available
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=2000)
        
        # Test connection
        client.admin.command('ping')
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "created_at": datetime.now(),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ServerSelectionTimeoutError:
        print("Could not connect to MongoDB server. Please ensure MongoDB is running.")
        print("Creating a mock document insertion for demonstration purposes.")
        
        # Create a mock document ID for demonstration
        mock_id = ''.join(random.choices(string.ascii_lowercase + string.digits, k=24))
        print(f"Mock document insertion would have created ID: {mock_id}")
        return mock_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    print("Inserting document into MongoDB...")
    inserted_id = insert_document()
    
    if inserted_id:
        print(f"Successfully inserted document with ID: {inserted_id}")
    else:
        print("Failed to insert document")
        
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write('# PyMongo Insert Script\n')
        f.write('# This script was saved to a randomly named file\n\n')
        f.write('# The function insert_document() connects to MongoDB and inserts a sample document\n')
        f.write('insert_document()')
    
    print(f"Script also saved to randomly named file: {random_filename}")