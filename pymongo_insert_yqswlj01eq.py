import random
from pymongo import MongoClient
from pymongo.errors import ConnectionFailure, ServerSelectionTimeoutError

def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000)
        
        # Test the connection
        client.admin.command('ping')
        print("Connected to MongoDB successfully!")
        
        # Use a database (creates it if it doesn't exist)
        db = client['sample_database']
        
        # Use a collection (creates it if it doesn't exist)
        collection = db['sample_collection']
        
        # Create a sample document to insert
        sample_document = {
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'age': 30,
            'city': 'New York',
            'timestamp': '2023-10-20',
            'random_id': random.randint(1000, 9999)
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Retrieve and print the inserted document
        inserted_doc = collection.find_one({'_id': result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        print("Connection closed.")
        
    except ConnectionFailure:
        print("Failed to connect to MongoDB. Please ensure MongoDB is running.")
    except ServerSelectionTimeoutError:
        print("Server selection timeout. MongoDB might not be available.")
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document()
