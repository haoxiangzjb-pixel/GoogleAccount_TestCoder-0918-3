import pymongo

# Connect to MongoDB
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/Access database and collection
    db = client["test_database"]
    collection = db["test_collection"]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "description": "Sample document inserted with PyMongo"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close connection
    client.close()
    print("Connection closed.")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
