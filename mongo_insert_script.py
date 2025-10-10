import pymongo
import random
import string

# Connect to MongoDB (assumes a local instance or modify the URI)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Specify the database and collection
db = client["sample_db"]
collection = db["sample_collection"]

# Create a sample document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

# Insert the document into the collection
result = collection.insert_one(document)

# Print the ID of the inserted document
print(f"Document inserted with ID: {result.inserted_id}")

# Generate a random filename
random_filename = "script_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"

# Save this script with the random filename
with open(random_filename, 'w') as f:
    f.write('# Generated script\n')
    f.write('import pymongo\n')
    f.write('import random\n')
    f.write('import string\n\n')
    f.write('# Connect to MongoDB (assumes a local instance or modify the URI)\n')
    f.write('client = pymongo.MongoClient("mongodb://localhost:27017/")\n\n')
    f.write('# Specify the database and collection\n')
    f.write('db = client["sample_db"]\n')
    f.write('collection = db["sample_collection"]\n\n')
    f.write('# Create a sample document to insert\n')
    f.write('document = {\n')
    f.write('    "name": "John Doe",\n')
    f.write('    "age": 30,\n')
    f.write('    "city": "New York",\n')
    f.write('    "random_id": \'\'.join(random.choices(string.ascii_letters + string.digits, k=8))\n')
    f.write('}\n\n')
    f.write('# Insert the document into the collection\n')
    f.write('result = collection.insert_one(document)\n\n')
    f.write('# Print the ID of the inserted document\n')
    f.write('print(f"Document inserted with ID: {result.inserted_id}")\n')

print(f"Script saved as {random_filename}")
