import redis
import random
import string

# Connect to Redis (assuming default localhost:6379)
try:
    r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
    r.ping()
    print("Connected to Redis successfully!")
except redis.ConnectionError:
    print("Could not connect to Redis. Please make sure Redis server is running.")
    exit(1)

# Generate a random key and value for demonstration
random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8))
random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))

# Set the key-value in Redis
result = r.set(random_key, random_value)
print(f"Set operation result: {result}")
print(f"Key: {random_key}")
print(f"Value: {random_value}")

# Verify the value was set by getting it back
retrieved_value = r.get(random_key)
print(f"Retrieved value: {retrieved_value}")