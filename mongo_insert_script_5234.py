import pymongo
from pymongo import MongoClient
import random
import string

# This script connects to a local MongoDB instance,
# creates a database named 'sample_db',
# a collection named 'sample_collection',
# and inserts a single document with a random string.

def random_string(length=10):
    """Generate a random string of fixed length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

# Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Create or switch to the database 'sample_db'
db = client['sample_db']

# Create or switch to the collection 'sample_collection'
collection = db['sample_collection']

# Create a document to insert
document_to_insert = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": random_string()
}

# Insert the document into the collection
result = collection.insert_one(document_to_insert)

# Print the ID of the inserted document
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()
