import pymongo
import random
import string

# Generate a random filename for the script
def random_filename():
    name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{name}.py"

# MongoDB connection details (adjust as needed)
MONGO_URI = "mongodb://localhost:27017/"
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

# Create a new client and connect to the server
client = pymongo.MongoClient(MONGO_URI)

# Access the database and collection
db = client[DATABASE_NAME]
collection = db[COLLECTION_NAME]

# Document to insert
document_to_insert = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

# Insert the document
result = collection.insert_one(document_to_insert)
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()

# Save this script to a randomly named file
with open(random_filename(), 'w') as f:
    f.write('# Auto-generated MongoDB insert script\n')
    f.write('import pymongo\n')
    f.write('import random\n')
    f.write('import string\n\n')
    f.write('# Connection details\n')
    f.write(f"MONGO_URI = '{MONGO_URI}'\n")
    f.write(f"DATABASE_NAME = '{DATABASE_NAME}'\n")
    f.write(f"COLLECTION_NAME = '{COLLECTION_NAME}'\n\n")
    f.write('client = pymongo.MongoClient(MONGO_URI)\n')
    f.write('db = client[DATABASE_NAME]\n')
    f.write('collection = db[COLLECTION_NAME]\n\n')
    f.write(f"document = {document_to_insert}\n\n")
    f.write('result = collection.insert_one(document)\n')
    f.write("print(f'Document inserted with ID: {result.inserted_id}')\n")
    f.write('client.close()\n')

print("This script has been saved to a new file with a random name.")