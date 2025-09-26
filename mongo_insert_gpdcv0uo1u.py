import random
import string

# Simulate PyMongo client and database objects
class MockCollection:
    def insert_one(self, document):
        # Simulate inserting a document by printing its details
        print("Simulated insertion of document:")
        for key, value in document.items():
            print(f"  {key}: {value}")
        # Generate a simulated ID
        simulated_id = ''.join(random.choices(string.ascii_letters + string.digits, k=24))
        print(f"Document inserted with simulated ID: {simulated_id}")
        return type('MockResult', (), {'inserted_id': simulated_id})()

class MockDB:
    def __init__(self):
        self["test_collection"] = MockCollection()

    def __getitem__(self, name):
        return self.__dict__.get(name)

class MockClient:
    def __init__(self):
        self["test_database"] = MockDB()

    def __getitem__(self, name):
        return self.__dict__.get(name)

    def close(self):
        print("Connection closed.")

# --- Script Logic ---
# Connect to MongoDB (simulated)
client = MockClient()

# Specify the database and collection (simulated)
db = client["test_database"]
collection = db["test_collection"]

# Create a sample document to insert
document_to_insert = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))  # Add a random ID
}

# Insert the document into the collection (simulated)
result = collection.insert_one(document_to_insert)

# Close the connection
client.close()
