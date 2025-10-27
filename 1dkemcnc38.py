
import pymongo

def insert_document():
    # Connect to MongoDB (assumes MongoDB is running locally on default port)
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create or connect to a database
    db = client["sample_db"]
    
    # Create or connect to a collection
    collection = db["sample_collection"]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": "2023-01-01T00:00:00Z"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    insert_document()
