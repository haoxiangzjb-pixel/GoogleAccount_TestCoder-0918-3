import pymongo
import random
import string
import os
import datetime

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_pymongo_script():
    """Create the PyMongo script content as a string"""
    script_content = '''import pymongo
import random
import string

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assuming local MongoDB instance)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or connect to a database
        db = client["sample_db"]
        
        # Create or connect to a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8)),
            "inserted_at": "TIMESTAMP_PLACEHOLDER"
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    inserted_id = insert_document()
    if inserted_id:
        print("Document insertion successful!")
    else:
        print("Document insertion failed!")
'''
    return script_content

def insert_document_and_save_script():
    """Insert a document into MongoDB and save the script to a randomly named file"""
    inserted_id = None
    try:
        # Connect to MongoDB (assuming local MongoDB instance)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or connect to a database
        db = client["sample_db"]
        
        # Create or connect to a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8)),
            "inserted_at": str(datetime.datetime.now())
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        inserted_id = result.inserted_id
        
        # Close the connection
        client.close()
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
    except Exception as e:
        print(f"An error occurred during MongoDB operation: {e}")

    # Create and save the script to a random filename regardless of MongoDB success
    script_content = create_pymongo_script()
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"PyMongo script saved to: {random_filename}")
    
    return inserted_id

if __name__ == "__main__":
    inserted_id = insert_document_and_save_script()
    if inserted_id:
        print("Document insertion and script saving successful!")
    else:
        print("Operation failed!")