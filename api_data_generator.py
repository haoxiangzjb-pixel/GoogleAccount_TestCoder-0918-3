import json
import random
import string
from datetime import datetime

def generate_mock_data():
    """Generates a mock JSON data structure."""
    data = {
        "timestamp": datetime.now().isoformat(),
        "users": [
            {
                "id": i,
                "name": f"User {i}",
                "email": f"user{i}@example.com",
                "active": random.choice([True, False])
            }
            for i in range(1, random.randint(3, 6))
        ],
        "status": "success"
    }
    return data

def save_to_random_file(data):
    """Saves the data to a randomly named JSON file."""
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.json'
    full_path = f'/workspace/{random_filename}'
    with open(full_path, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=2)
    print(f"Data saved to {full_path}")
    return full_path

if __name__ == "__main__":
    mock_data = generate_mock_data()
    save_to_random_file(mock_data)