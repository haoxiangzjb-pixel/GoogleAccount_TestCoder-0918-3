import random
import string
from pymongo import MongoClient

def insert_sample_document():
    """
    Connect to MongoDB and insert a sample document
    This function creates a connection to MongoDB, inserts a document
    with random data, and returns the inserted document's ID
    """
    try:
        # Connect to MongoDB (default local instance)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Access a database (will be created if it doesn't exist)
        db = client['test_database']
        
        # Access a collection (will be created if it doesn't exist)
        collection = db['test_collection']
        
        # Create a sample document with some random data
        document = {
            "name": f"User_{random.randint(1, 1000)}",
            "email": f"user{random.randint(1, 1000)}@example.com",
            "age": random.randint(18, 80),
            "city": random.choice(["New York", "Los Angeles", "Chicago", "Houston", "Phoenix"]),
            "timestamp": "2023-10-21",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=12))
        }
        
        # Insert the document into the collection
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the MongoDB connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred while inserting document: {e}")
        return None

def main():
    """Main function to run the script"""
    print("Starting PyMongo insert operation...")
    
    # Insert a document
    doc_id = insert_sample_document()
    
    if doc_id:
        print(f"Successfully inserted document with ID: {doc_id}")
    else:
        print("Failed to insert document")

if __name__ == "__main__":
    main()