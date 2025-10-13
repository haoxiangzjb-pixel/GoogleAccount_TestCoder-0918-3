import json
import random
import string

def generate_mock_data():
    """Generates a mock JSON structure representing API response data."""
    data = {
        "status": "success",
        "data": {
            "id": random.randint(1, 1000),
            "name": "".join(random.choices(string.ascii_letters, k=8)),
            "email": "".join(random.choices(string.ascii_lowercase + string.digits, k=5)) + "@example.com",
            "active": random.choice([True, False]),
            "tags": ["".join(random.choices(string.ascii_lowercase, k=4)) for _ in range(random.randint(1, 3))]
        },
        "timestamp": "2023-10-27T10:00:00Z"
    }
    return data

def save_to_random_file(data):
    """Saves the given data to a randomly named JSON file."""
    random_filename = "api_response_" + "".join(random.choices(string.ascii_lowercase + string.digits, k=6)) + ".json"
    full_path = f"/workspace/{random_filename}"
    
    with open(full_path, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=2)
    
    print(f"Mock API data saved to {full_path}")
    return full_path

if __name__ == "__main__":
    mock_data = generate_mock_data()
    file_path = save_to_random_file(mock_data)