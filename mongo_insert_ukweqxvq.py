import pymongo
import random
import string

def generate_random_document():
    """Generate a random document to insert into MongoDB."""
    return {
        "name": "User_" + ''.join(random.choices(string.ascii_lowercase, k=6)),
        "age": random.randint(18, 99),
        "email": "user@example.com",
        "tags": ["python", "pymongo", "database"],
        "status": "active"
    }

def insert_document(uri="mongodb://localhost:27017/", db_name="testdb", collection_name="testcollection"):
    """
    Connect to MongoDB and insert a document.
    
    Args:
        uri: MongoDB connection URI
        db_name: Database name
        collection_name: Collection name
    """
    try:
        # Create a MongoDB client
        client = pymongo.MongoClient(uri)
        
        # Select database and collection
        db = client[db_name]
        collection = db[collection_name]
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted successfully!")
        print(f"Inserted document: {document}")
        print(f"Insert ID: {result.inserted_id}")
        
        return document
        
    except pymongo.errors.ConnectionFailure as e:
        print(f"Failed to connect to MongoDB: {e}")
    except Exception as e:
        print(f"An error occurred: {e}")
    finally:
        client.close()

if __name__ == "__main__":
    insert_document()
