import redis
import random
import string

def generate_random_key():
    """Generate a random string for our Redis key"""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=10))

def main():
    # Connect to Redis (assuming it's running locally on default port)
    try:
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Generate a random key and value
        key = generate_random_key()
        value = "Hello, Redis!"
        
        # Set the key-value pair
        r.set(key, value)
        
        # Verify it was set
        retrieved_value = r.get(key)
        
        print(f"Set key: {key}")
        print(f"Value: {value}")
        print(f"Retrieved value: {retrieved_value}")
        print("Key-value pair successfully set in Redis!")
        
    except Exception as e:
        print(f"Error connecting to Redis: {e}")

if __name__ == "__main__":
    main()