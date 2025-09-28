import random
from pymongo import MongoClient

# Generate a random filename for this script
random_filename = f"mongo_insert_{random.randint(1000, 9999)}.py"

# --- MongoDB Connection ---
# Replace with your MongoDB connection string.
# For a local instance, it's usually 'mongodb://localhost:27017/'
# For an Atlas cluster, use the full 'mongodb+srv://' URI.
client = MongoClient('mongodb://localhost:27017/')

# Connect to a database (it will be created if it doesn't exist)
db = client['my_database']

# Connect to a collection (it will be created if it doesn't exist)
collection = db['my_collection']

# Define the document to insert
document_to_insert = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": random.randint(100, 999)
}

# Insert the document
result = collection.insert_one(document_to_insert)

# Print the ID of the inserted document
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection (optional, as it's often handled by the application lifecycle)
client.close()

print(f"Script saved to: {random_filename}")
# Note: This script itself is saved as 'mongo_insert_script.py'.
# The 'random_filename' variable demonstrates how you might generate a unique name,
# but the actual file is saved with the name given during creation.