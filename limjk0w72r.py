
import pymongo

# MongoDB connection details
MONGO_HOST = "localhost"
MONGO_PORT = 27017
DB_NAME = "test_db"
COLLECTION_NAME = "test_collection"

# Connect to MongoDB
client = pymongo.MongoClient(MONGO_HOST, MONGO_PORT)
db = client[DB_NAME]
collection = db[COLLECTION_NAME]

# Document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York"
}

# Insert the document
result = collection.insert_one(document)
print(f"Document inserted with ID: {{result.inserted_id}}")

# Close the connection
client.close()
