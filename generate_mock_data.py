import json
import random
import string

def generate_mock_data():
    """Generates a mock JSON object."""
    data = {
        "status": "success",
        "data": {
            "user_id": random.randint(1000, 9999),
            "username": "".join(random.choices(string.ascii_lowercase, k=8)),
            "email": "".join(random.choices(string.ascii_lowercase + string.digits, k=10)) + "@example.com",
            "is_active": random.choice([True, False]),
            "profile": {
                "first_name": "".join(random.choices(string.ascii_letters, k=6)),
                "last_name": "".join(random.choices(string.ascii_letters, k=8)),
                "age": random.randint(18, 65)
            }
        }
    }
    return data

def save_to_random_file(data):
    """Saves the data to a randomly named JSON file."""
    random_filename = "mock_data_" + "".join(random.choices(string.ascii_lowercase + string.digits, k=12)) + ".json"
    full_path = f"/workspace/{random_filename}"
    with open(full_path, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=4)
    return full_path

if __name__ == "__main__":
    mock_data = generate_mock_data()
    file_path = save_to_random_file(mock_data)
    print(f"Mock data saved to {file_path}")