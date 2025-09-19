import random
import string
import pymongo
from datetime import datetime
import os
import sys

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"mongo_script_{random_chars}.py"

def insert_document():
    """Connect to MongoDB and insert a document"""
    try:
        # Connect to MongoDB (using localhost default)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database
        db = client["test_database"]
        
        # Create/access collection
        collection = db["test_collection"]
        
        # Sample document to insert
        document = {
            "name": "Sample Document",
            "created_at": datetime.now(),
            "data": {
                "field1": "value1",
                "field2": "value2"
            }
        }
        
        # Insert document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Document content: {document}")
        
        # Close connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"Error occurred: {e}")
        return None

def save_copy_with_random_name():
    """Save a copy of this script with a random filename"""
    try:
        # Get the current script's filename
        current_file = os.path.basename(__file__)
        
        # Generate a random filename
        new_filename = generate_random_filename()
        
        # Read current script content
        with open(current_file, 'r') as f:
            content = f.read()
        
        # Write to new file
        with open(new_filename, 'w') as f:
            f.write(content)
        
        print(f"Script saved as: {new_filename}")
        return new_filename
    except Exception as e:
        print(f"Error saving copy: {e}")
        return None

if __name__ == "__main__":
    print("Starting MongoDB document insertion...")
    doc_id = insert_document()
    if doc_id:
        print("Document successfully inserted!")
        print("Saving a copy of this script with a random name...")
        saved_file = save_copy_with_random_name()
        if saved_file:
            print(f"Copy saved successfully as {saved_file}")
        else:
            print("Failed to save copy.")
    else:
        print("Failed to insert document.")