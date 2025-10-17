import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_pymongo_script():
    """Create a PyMongo script to insert a document"""
    script_content = '''import pymongo

# Connect to MongoDB (assuming local installation with default port)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or access a database
db = client["sample_database"]

# Create or access a collection
collection = db["sample_collection"]

# Document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "email": "john.doe@example.com"
}

# Insert the document
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the insertion by finding the document
retrieved_doc = collection.find_one({"_id": result.inserted_id})
print(f"Retrieved document: {retrieved_doc}")

# Close the connection
client.close()
'''
    return script_content

if __name__ == "__main__":
    # Generate the script content
    script_content = create_pymongo_script()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"PyMongo script created successfully: {random_filename}")