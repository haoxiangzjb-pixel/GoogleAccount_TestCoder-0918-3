import random
import string
from pymongo import MongoClient

# --- Configuration ---
# Replace these with your actual MongoDB connection details
MONGO_HOST = "localhost"  # e.g., "192.168.1.100" or "my-mongo-instance.cloud.mongodb.net"
MONGO_PORT = 27017        # Default port is 27017
MONGO_USERNAME = None     # e.g., "my_username"
MONGO_PASSWORD = None     # e.g., "my_password"
MONGO_AUTH_SOURCE = "admin" # Often "admin" or the name of the database you are connecting to
MONGO_DATABASE_NAME = "my_database"
MONGO_COLLECTION_NAME = "my_collection"

# --- Connection String Construction ---
if MONGO_USERNAME and MONGO_PASSWORD:
    # Construct a URI with authentication
    connection_uri = f"mongodb://{MONGO_USERNAME}:{MONGO_PASSWORD}@{MONGO_HOST}:{MONGO_PORT}/{MONGO_DATABASE_NAME}?authSource={MONGO_AUTH_SOURCE}"
else:
    # Construct a basic URI without authentication
    connection_uri = f"mongodb://{MONGO_HOST}:{MONGO_PORT}/{MONGO_DATABASE_NAME}"

# --- Connect to MongoDB ---
print(f"Connecting to: {connection_uri}")
try:
    client = MongoClient(connection_uri)
    # Test the connection
    client.admin.command('ping')
    print("Connected successfully to MongoDB!")
except Exception as e:
    print(f"Error connecting to MongoDB: {e}")
    exit(1)

# --- Access Database and Collection ---
db = client[MONGO_DATABASE_NAME]
collection = db[MONGO_COLLECTION_NAME]

# --- Create a Document to Insert ---
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

# --- Insert the Document ---
try:
    result = collection.insert_one(document)
    print(f"Document inserted successfully with ID: {result.inserted_id}")
except Exception as e:
    print(f"Error inserting document: {e}")

# --- Close the Connection ---
client.close()
print("Connection closed.")
