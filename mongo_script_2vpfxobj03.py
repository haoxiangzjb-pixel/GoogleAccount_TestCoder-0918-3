import random
import string
import pymongo
from pymongo import MongoClient

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"mongo_script_{random_chars}.py"

def insert_document():
    """Insert a document into MongoDB"""
    # Connect to MongoDB (assuming local instance)
    try:
        client = MongoClient('mongodb://localhost:27017/')
        db = client['test_database']
        collection = db['test_collection']
        
        # Document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "interests": ["reading", "coding", "hiking"]
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        found_document = collection.find_one({"_id": result.inserted_id})
        print(f"Found document: {found_document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    print("Running MongoDB document insertion script...")
    insert_document()