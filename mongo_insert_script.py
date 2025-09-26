import random
import string
from pymongo import MongoClient

# --- Configuration ---
# Replace these with your actual MongoDB connection details
MONGO_URI = "mongodb://localhost:27017/"  # Default local URI
DATABASE_NAME = "test_database"
COLLECTION_NAME = "test_collection"

def generate_random_filename(length=10):
    """Generates a random filename with a .py extension."""
    letters = string.ascii_lowercase
    random_part = ''.join(random.choice(letters) for i in range(length))
    return f"{random_part}.py"

def main():
    # Connect to MongoDB
    client = MongoClient(MONGO_URI)
    db = client[DATABASE_NAME]
    collection = db[COLLECTION_NAME]

    # Document to insert
    sample_document = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "random_id": random.randint(1000, 9999)
    }

    # Insert the document
    result = collection.insert_one(sample_document)
    print(f"Document inserted with ID: {result.inserted_id}")

    # Generate a random filename
    random_filename = generate_random_filename()

    # Save this script (or any content) to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('# This is a randomly generated Python script.\n')
        f.write('# It was created after inserting a document into MongoDB.\n\n')
        f.write(f'# Document inserted: {sample_document}\n')

    print(f"Script saved to randomly named file: {random_filename}")

    # Close the connection
    client.close()

if __name__ == "__main__":
    main()
