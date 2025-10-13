import random
from pymongo import MongoClient

# --- Configuration ---
MONGO_URI = "mongodb://localhost:27017/"
DB_NAME = "random_db"
COLLECTION_NAME = "random_collection"
# --- End Configuration ---

def main():
    client = MongoClient(MONGO_URI)
    db = client[DB_NAME]
    collection = db[COLLECTION_NAME]

    # The document to be inserted
    document = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "random_id": random.randint(1000, 9999),
        "timestamp": "INSERTION_TIMESTAMP_PLACEHOLDER"
    }

    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")

    client.close()

if __name__ == "__main__":
    main()
