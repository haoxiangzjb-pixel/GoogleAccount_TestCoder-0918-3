import pymongo

def insert_sample_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assuming local installation with default port)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "Jane Smith",
            "email": "jane.smith@example.com",
            "age": 28,
            "city": "San Francisco",
            "random_id": "8217"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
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
    insert_sample_document()
