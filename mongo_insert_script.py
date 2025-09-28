import random
import string
from pymongo import MongoClient

# Connect to MongoDB (replace with your connection string)
client = MongoClient('mongodb://localhost:27017/')
db = client['test_database']
collection = db['test_collection']

# Create a document with a random string for its 'name' field
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
document = {
    "name": f"RandomDocument_{random_name}",
    "description": "This is a test document inserted by a PyMongo script.",
    "value": random.randint(1, 100)
}

# Insert the document
result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()
