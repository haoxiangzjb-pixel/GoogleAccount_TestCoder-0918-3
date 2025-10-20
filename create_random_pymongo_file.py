import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def create_pymongo_script():
    """Create a PyMongo script content."""
    script_content = '''import pymongo
import random
import string

# Create a connection to MongoDB (assuming it's running locally on default port 27017)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or connect to a database
db = client["sample_database"]

# Create or connect to a collection
collection = db["sample_collection"]

# Create a sample document to insert
document = {
    "name": "John Doe",
    "email": "john.doe@example.com",
    "age": 30,
    "city": "New York"
}

# Insert the document into the collection
result = collection.insert_one(document)

# Print the ID of the inserted document
print(f"Document inserted with ID: {result.inserted_id}")

# Verify the document was inserted by finding it
retrieved_document = collection.find_one({"_id": result.inserted_id})
print(f"Retrieved document: {retrieved_document}")

# Close the connection
client.close()

print("Document insertion completed successfully!")
'''
    return script_content

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the PyMongo script content
    script_content = create_pymongo_script()
    
    # Write the script to the randomly named file
    filepath = os.path.join("/workspace", random_filename)
    with open(filepath, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo script saved to: {filepath}")

if __name__ == "__main__":
    main()