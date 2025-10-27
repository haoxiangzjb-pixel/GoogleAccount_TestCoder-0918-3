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
        print("Could not connect to Redis server. Here's how the code would work:")
        print("1. Connect to Redis: redis.Redis(host='localhost', port=6379, db=0)")
        print("2. Set a key-value: r.set('my_key', 'my_value')")
        print("3. Get a value: r.get('my_key')")
        print("To run this script properly, please start a Redis server first.")
        return None, None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None, None

if __name__ == "__main__":
    print("Python script that sets a key-value in Redis")
    set_redis_key()