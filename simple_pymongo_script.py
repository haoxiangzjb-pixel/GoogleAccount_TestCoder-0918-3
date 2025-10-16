import random
import string

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# PyMongo script content that would insert a document
pymongo_script = '''import pymongo

# Connect to MongoDB
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/Access database and collection
    db = client["test_database"]
    collection = db["test_collection"]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "description": "Sample document inserted with PyMongo"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close connection
    client.close()
    print("Connection closed.")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
'''

# Generate random filename and write the script to it
random_filename = generate_random_filename()
with open(random_filename, 'w') as file:
    file.write(pymongo_script)

print(f"Randomly named file created: {random_filename}")
print("The file contains a PyMongo script that would insert a document when MongoDB is running.")