import random
from pymongo import MongoClient

# --- Configuration ---
MONGO_URI = "mongodb://localhost:27017/"  # Update this if your MongoDB server is elsewhere
DB_NAME = "random_db"
COLLECTION_NAME = "random_collection"
# --- End Configuration ---

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_id = random.randint(10000, 99999)
    return f"insert_script_{random_id}.py"

def create_insert_script():
    """Creates the content for the Python script to insert a document."""
    script_content = f'''import random
from pymongo import MongoClient

# --- Configuration ---
MONGO_URI = "{MONGO_URI}"
DB_NAME = "{DB_NAME}"
COLLECTION_NAME = "{COLLECTION_NAME}"
# --- End Configuration ---

def main():
    client = MongoClient(MONGO_URI)
    db = client[DB_NAME]
    collection = db[COLLECTION_NAME]

    # The document to be inserted
    document = {{
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "random_id": random.randint(1000, 9999),
        "timestamp": "INSERTION_TIMESTAMP_PLACEHOLDER"
    }}

    result = collection.insert_one(document)
    print(f"Document inserted with ID: {{result.inserted_id}}")

    client.close()

if __name__ == "__main__":
    main()
'''
    return script_content

if __name__ == "__main__":
    script_code = create_insert_script()
    filename = generate_random_filename()
    with open(filename, 'w') as f:
        f.write(script_code)
    
    print(f"Python script created: {{filename}}")
