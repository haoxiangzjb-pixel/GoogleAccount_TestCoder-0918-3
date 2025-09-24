import pymongo
import random
import string

# Connect to MongoDB (assumes a local instance or adjust connection string)
client = pymongo.MongoClient("mongodb://localhost:27017/")
db = client["test_database"]
collection = db["test_collection"]

# Generate a random document
random_name = ''.join(random.choices(string.ascii_letters, k=8))
random_value = random.randint(1, 100)
document = {
    "name": random_name,
    "value": random_value,
    "description": f"A randomly generated document with value {random_value}."
}

# Insert the document
result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()