import pymongo
import random
import string

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Connect to MongoDB (assuming local MongoDB instance)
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
        "timestamp": pymongo.MongoClient().server_info()['localTime'] if client.admin.command('ping')['ok'] == 1.0 else None
    }
    
    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Create a new Python file with random name containing this script
    random_filename = generate_random_filename()
    
    script_content = '''import pymongo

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
        "created_from_random_file": True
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
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Randomly named file created: {random_filename}")
    
    # Close connection
    client.close()
    print("Connection closed.")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")