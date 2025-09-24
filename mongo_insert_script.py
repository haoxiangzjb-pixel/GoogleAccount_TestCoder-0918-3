import random
import string
from pymongo import MongoClient

# --- Configuration ---
# Replace these with your actual MongoDB connection details
MONGO_HOST = "localhost"  # e.g., "localhost", "192.168.1.100", "mongodb.net"
MONGO_PORT = 27017        # Default port is 27017
MONGO_USERNAME = None     # Set to your username if authentication is required
MONGO_PASSWORD = None     # Set to your password if authentication is required
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

# --- Connection String ---
# If using username/password, format the connection string like this:
# CONNECTION_STRING = f"mongodb://{MONGO_USERNAME}:{MONGO_PASSWORD}@{MONGO_HOST}:{MONGO_PORT}/?authSource=admin"
# For a local, non-authenticated instance, the default localhost string is usually sufficient.
CONNECTION_STRING = f"mongodb://{MONGO_HOST}:{MONGO_PORT}/"

def connect_to_mongo():
    """Establishes a connection to the MongoDB instance."""
    try:
        client = MongoClient(CONNECTION_STRING)
        # Test the connection
        client.admin.command('ping')
        print("Connected successfully to MongoDB!")
        return client
    except Exception as e:
        print(f"Error connecting to MongoDB: {e}")
        return None

def insert_document(client, db_name, collection_name, document):
    """Inserts a document into the specified collection."""
    try:
        db = client[db_name]
        collection = db[collection_name]
        result = collection.insert_one(document)
        print(f"Document inserted successfully with ID: {result.inserted_id}")
        return result.inserted_id
    except Exception as e:
        print(f"Error inserting document: {e}")
        return None

def main():
    # Connect to MongoDB
    client = connect_to_mongo()
    if not client:
        return

    # Define the document to insert
    document_to_insert = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    }

    # Insert the document
    insert_document(client, DATABASE_NAME, COLLECTION_NAME, document_to_insert)

    # Close the connection
    client.close()
    print("Connection to MongoDB closed.")

if __name__ == "__main__":
    main()
