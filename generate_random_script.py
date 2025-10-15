import random
import string
import os

# PyMongo script content
pymongo_script = '''import pymongo
import random
import string

# Connect to MongoDB (assuming local installation with default settings)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create/access a database
db = client["test_database"]

# Create/access a collection
collection = db["test_collection"]

# Create a sample document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
}

# Insert the document
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the document was inserted
retrieved_doc = collection.find_one({"_id": result.inserted_id})
print(f"Retrieved document: {retrieved_doc}")

# Close the connection
client.close()
'''

# Generate a random filename
random_filename = "pymongo_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"

# Write the script to the randomly named file
with open(random_filename, 'w') as f:
    f.write(pymongo_script)

print(f"PyMongo script saved to: {random_filename}")