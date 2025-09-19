import random
import string
import pymongo
from datetime import datetime
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"pymongo_demo_{random_chars}.py"

def pymongo_insert_example():
    """Demonstrate PyMongo insert syntax without actual connection"""
    # This is example code that shows how to use PyMongo to insert a document
    # It's not executed due to no MongoDB instance running
    
    example_code = '''
import pymongo
from datetime import datetime

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Access database
db = client["example_database"]

# Access collection
collection = db["example_collection"]

# Document to insert
document = {
    "name": "John Doe",
    "email": "john.doe@example.com",
    "age": 30,
    "created_at": datetime.now()
}

# Insert document
result = collection.insert_one(document)
print(f"Inserted document with ID: {result.inserted_id}")

# Close connection
client.close()
'''
    
    print("PyMongo insert document example:")
    print(example_code)
    return example_code

def save_copy_with_random_name():
    """Save a copy of this script with a random filename"""
    try:
        # Generate a random filename
        new_filename = generate_random_filename()
        
        # Read current script content
        with open(__file__, 'r') as f:
            content = f.read()
        
        # Write to new file
        with open(new_filename, 'w') as f:
            f.write(content)
        
        print(f"Script saved as: {new_filename}")
        return new_filename
    except Exception as e:
        print(f"Error saving copy: {e}")
        return None

if __name__ == "__main__":
    print("PyMongo Document Insertion Demo")
    print("=" * 40)
    
    # Show PyMongo example code
    pymongo_insert_example()
    
    # Save a copy with random name
    print("Saving a copy of this script with a random name...")
    saved_file = save_copy_with_random_name()
    if saved_file:
        print(f"Copy saved successfully as {saved_file}")
    else:
        print("Failed to save copy.")