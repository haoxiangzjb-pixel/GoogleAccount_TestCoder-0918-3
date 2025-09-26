import random
import string
from pymongo import MongoClient

# Connect to MongoDB (assumes a local instance or modify the URI)
client = MongoClient('mongodb://localhost:27017/')

# Select the database and collection
db = client['sample_db']
collection = db['sample_collection']

# Generate a random string for the document's name field
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))

# Create the document to insert
document = {
    "name": f"RandomDocument_{random_name}",
    "value": random.randint(1, 100),
    "status": "active"
}

# Insert the document into the collection
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()
