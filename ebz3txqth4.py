import pymongo

# Connect to MongoDB (assuming local installation with default port)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or access a database
db = client["sample_database"]

# Create or access a collection
collection = db["sample_collection"]

# Document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "email": "john.doe@example.com"
}

# Insert the document
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the insertion by finding the document
retrieved_doc = collection.find_one({"_id": result.inserted_id})
print(f"Retrieved document: {retrieved_doc}")

# Close the connection
client.close()
