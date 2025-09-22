import random
import string

# Generate a random filename with .scala extension
filename = ''.join(random.choices(string.ascii_lowercase, k=10)) + '.scala'
print(filename)