#!/usr/bin/env python3
import random
import string
import sys

# Generate a random string of 10 characters
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = random_name + ".sh"
print(filename)