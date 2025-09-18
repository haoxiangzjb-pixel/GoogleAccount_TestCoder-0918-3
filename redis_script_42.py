import redis
import random
import string

def generate_random_key():
    """Generate a random string for use as a key"""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=10))

def generate_random_value():
    """Generate a random string for use as a value"""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=20))

def main():
    # Connect to Redis (default localhost:6379)
    try:
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        # Test the connection
        r.ping()
        print("Connected to Redis successfully!")
    except redis.ConnectionError:
        print("Could not connect to Redis. Please ensure Redis is running.")
        return
    
    # Generate a random key-value pair
    key = generate_random_key()
    value = generate_random_value()
    
    # Set the key-value in Redis
    r.set(key, value)
    print(f"Set key '{key}' with value '{value}'")
    
    # Verify by getting the value
    retrieved_value = r.get(key)
    print(f"Retrieved value for key '{key}': {retrieved_value}")
    
    # Clean up (optional)
    # r.delete(key)

if __name__ == "__main__":
    main()