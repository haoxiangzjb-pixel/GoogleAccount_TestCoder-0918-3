import redis
import random
import string

def random_string(length=10):
    """Generate a random string of specified length."""
    letters = string.ascii_lowercase + string.digits
    return ''.join(random.choice(letters) for i in range(length))

def set_redis_key():
    """Connect to Redis and set a key-value pair."""
    try:
        # Connect to Redis (assuming default localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Generate a random key and value
        random_key = f"key_{random_string()}"
        random_value = f"value_{random_string()}"
        
        # Set the key-value pair in Redis
        r.set(random_key, random_value)
        
        print(f"Set key '{random_key}' with value '{random_value}' in Redis")
        
        # Verify the key was set by getting it back
        retrieved_value = r.get(random_key)
        print(f"Retrieved value for key '{random_key}': {retrieved_value}")
        
        return random_key, random_value
        
    except redis.ConnectionError:
        print("Could not connect to Redis. Please make sure Redis server is running.")
        return None, None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None, None

if __name__ == "__main__":
    set_redis_key()