import pymongo

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create/access a database
db = client["sample_database"]

# Create/access a collection
collection = db["sample_collection"]

# Document to insert
document = {
    "name": "Sample User",
    "age": 28,
    "email": "sample@example.com",
    "city": "Sample City",
    "timestamp": "2023-01-01"
}

# Insert the document
result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")

# Find and print the inserted document
inserted_doc = collection.find_one({"_id": result.inserted_id})
print(f"Document: {inserted_doc}")
