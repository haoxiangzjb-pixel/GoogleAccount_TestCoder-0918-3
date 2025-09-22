import random
import string

def generate_random_filename():
    # Generate a random string of 8 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return random_string + '.adb'

if __name__ == '__main__':
    filename = generate_random_filename()
    print(filename)