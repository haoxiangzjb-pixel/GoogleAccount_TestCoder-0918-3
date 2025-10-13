import pymongo

# Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Access a database (creates it if it doesn't exist)
db = client["sample_db"]

# Access a collection (creates it if it doesn't exist)
collection = db["sample_collection"]

# Define a document to insert
document = {
    "name": "John Doe",
    "age": 35,
    "city": "New York",
    "profession": "Engineer"
}

# Insert the document into the collection
result = collection.insert_one(document)

# Print the ID of the inserted document
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection (optional, as it's often handled by the application lifecycle)
client.close()
