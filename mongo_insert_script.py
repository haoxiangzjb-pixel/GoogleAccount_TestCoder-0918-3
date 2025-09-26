import pymongo
import random
import string

# Connect to MongoDB (assumes a local instance or default connection string)
# Replace with your connection string if connecting to a remote instance or Atlas
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Specify the database and collection
db = client["test_database"]
collection = db["test_collection"]

# Create a sample document to insert
document_to_insert = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))  # Add a random ID
}

# Insert the document into the collection
result = collection.insert_one(document_to_insert)

# Print the ID of the inserted document
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()
