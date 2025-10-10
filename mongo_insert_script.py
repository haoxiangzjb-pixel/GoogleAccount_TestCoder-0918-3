import pymongo
import random
import string

# Generate a random filename for the script
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# MongoDB connection details (adjust if your setup is different)
MONGO_HOST = "localhost"
MONGO_PORT = 27017
DB_NAME = "test_db"
COLLECTION_NAME = "test_collection"

# Create a new script content
script_content = '''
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
'''

# Write the script content to a randomly named file
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"MongoDB insert script created: {{random_filename}}")

# Attempt to connect to MongoDB and insert a document
try:
    client = pymongo.MongoClient(MONGO_HOST, MONGO_PORT)
    db = client[DB_NAME]
    collection = db[COLLECTION_NAME]

    # Document to insert
    document = {
        "name": "Jane Smith",
        "age": 25,
        "city": "San Francisco",
        "script_file": random_filename
    }

    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted into MongoDB with ID: {{result.inserted_id}}")

    # Close the connection
    client.close()
    print("MongoDB connection closed.")
except pymongo.errors.ServerSelectionTimeoutError:
    print(f"Could not connect to MongoDB server at {{MONGO_HOST}}:{{MONGO_PORT}}. The document was not inserted.")
except Exception as e:
    print(f"An error occurred while connecting to MongoDB or inserting the document: {{e}}")
