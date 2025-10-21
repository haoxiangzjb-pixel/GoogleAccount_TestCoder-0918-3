import pymongo
from pymongo import MongoClient
import random
import string

def connect_to_mongodb():
    # For this example, we'll use a local MongoDB instance
    # In a real application, you would connect to your MongoDB server
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/use a database
        db = client['sample_db']
        
        # Create/use a collection
        collection = db['sample_collection']
        
        # Create a sample document to insert
        sample_document = {
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'age': 30,
            'city': 'New York',
            'random_id': ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f'Document inserted with ID: {result.inserted_id}')
        print(f'Inserted document: {sample_document}')
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f'Error connecting to MongoDB: {e}')
        print('Note: Make sure MongoDB is running on your system')

if __name__ == '__main__':
    connect_to_mongodb()
