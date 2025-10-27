import pymongo
import random
import string

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Sample PyMongo script to insert a document
def insert_document():
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port)
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=5000)
        
        # Create or connect to a database
        db = client["sample_db"]
        
        # Create or connect to a collection
        collection = db["sample_collection"]
        
        # Document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "2023-01-01T00:00:00Z"
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
    except Exception as e:
        print(f"Could not connect to MongoDB: {e}")
        print("This is expected if MongoDB is not running locally.")
        return None

# Create the PyMongo script content as a string
pymongo_code = '''
import pymongo

def insert_document():
    # Connect to MongoDB (assumes MongoDB is running locally on default port)
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create or connect to a database
    db = client["sample_db"]
    
    # Create or connect to a collection
    collection = db["sample_collection"]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": "2023-01-01T00:00:00Z"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    insert_document()
'''

# Generate random filename
random_filename = generate_random_filename()

# Write the PyMongo script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(pymongo_code)

print(f"PyMongo script saved to: {random_filename}")

# Execute the function to insert a document
insert_document()