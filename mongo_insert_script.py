import random
import string
from pymongo import MongoClient

# Connect to MongoDB (assumes a local instance or standard remote setup)
# Replace the URI with your actual connection string if different
client = MongoClient('mongodb://localhost:27017/')

# Access a database (it will be created if it doesn't exist)
db = client['sample_database']

# Access a collection (it will be created if it doesn't exist)
collection = db['sample_collection']

# Create a sample document to insert
document_to_insert = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

# Insert the document into the collection
insert_result = collection.insert_one(document_to_insert)

print(f"Document inserted with ID: {insert_result.inserted_id}")

# Close the connection
client.close()

print("Script executed successfully.")