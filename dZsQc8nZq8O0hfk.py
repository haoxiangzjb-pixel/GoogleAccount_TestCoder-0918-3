import pymongo
import random
import string

def generate_random_string(length=10):
    """Generate a random string of fixed length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def insert_document():
    # Connect to MongoDB (assuming it's running locally on default port)
    # If MongoDB is running elsewhere, update the connection string accordingly
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Access or create a database
    db = client["test_database"]
    
    # Access or create a collection
    collection = db["test_collection"]
    
    # Create a sample document
    document = {
        "_id": generate_random_string(8),
        "name": "Sample Document",
        "value": random.randint(1, 100),
        "tags": ["sample", "document", "pymongo"],
        "metadata": {
            "created_by": "pymongo_script",
            "version": "1.0"
        }
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Inserted document with ID: {result.inserted_id}")
    print(f"Document content: {document}")
    
    # Verify the insertion by finding the document
    found_document = collection.find_one({"_id": result.inserted_id})
    print(f"Retrieved document: {found_document}")
    
    # Close the connection
    client.close()

if __name__ == "__main__":
    insert_document()
