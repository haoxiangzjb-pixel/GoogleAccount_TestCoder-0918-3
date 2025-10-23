import pymongo
import random
import string

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Create the Python script content that inserts a document
script_content = '''import pymongo

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create/access a database
db = client["sample_database"]

# Create/access a collection
collection = db["sample_collection"]

# Document to insert
document = {
    "name": "Sample User",
    "age": 28,
    "email": "sample@example.com",
    "city": "Sample City",
    "timestamp": "2023-01-01"
}

# Insert the document
result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")

# Find and print the inserted document
inserted_doc = collection.find_one({"_id": result.inserted_id})
print(f"Document: {inserted_doc}")
'''

# Generate a random filename
random_filename = generate_random_filename()

# Connect to MongoDB (assuming local MongoDB instance) and insert document if possible
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/access a database
    db = client["sample_database"]
    
    # Create/access a collection
    collection = db["sample_collection"]
    
    # Create a sample document to insert
    sample_document = {
        "name": "John Doe",
        "age": 35,
        "email": "john.doe@example.com",
        "city": "New York",
        "date_created": "2023-01-01"
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Verify the document was inserted
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"Inserted document: {inserted_doc}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred during MongoDB operations: {e}")

# Write the script content to the randomly named file (always happens)
with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"PyMongo script saved to: {random_filename}")