import redis
import random
import string

def generate_random_key():
    """Generates a random string key."""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=10))

def main():
    # Connect to Redis server
    try:
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        r.ping() # Check if connection is successful
        print("Connected to Redis successfully.")
    except redis.ConnectionError:
        print("Error: Could not connect to Redis server. Please ensure it is running.")
        return

    # Generate a random key and define a value
    key = generate_random_key()
    value = "Hello, Redis!"

    # Set the key-value pair in Redis
    r.set(key, value)
    print(f"Set key '{key}' with value '{value}'.")

    # Verify by getting the value back
    retrieved_value = r.get(key)
    print(f"Retrieved value for key '{key}': {retrieved_value}")

if __name__ == "__main__":
    main()