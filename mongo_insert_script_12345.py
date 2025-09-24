import random
from pymongo import MongoClient

# Generate a random number for the filename
random_num = random.randint(10000, 99999)

# Create a MongoDB client (replace with your connection string)
client = MongoClient('mongodb://localhost:27017/')  # Adjust connection string as needed

# Access a database (creates it if it doesn't exist)
db = client['my_database']

# Access a collection (creates it if it doesn't exist)
collection = db['my_collection']

# Define the document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": random_num
}

# Insert the document into the collection
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")
print(f"Script saved as: mongo_insert_script_{random_num}.py")

# Close the connection
client.close()
