import redis
import random
import string

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Python script content to set a key-value in Redis
script_content = '''
import redis

# Connect to Redis (adjust host and port as needed)
r = redis.Redis(host='localhost', port=6379, db=0)

# Set a key-value pair
r.set('my_key', 'my_value')

print("Key-value pair set in Redis!")
'''

# Write the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Python script generated and saved as {random_filename}")