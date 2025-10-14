import random
import string

def generate_random_filename(ext='.py'):
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ext

def factorial(n):
    if n < 0:
        raise ValueError('Factorial is not defined for negative numbers.')
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

source_code = '''def factorial(n):
    if n < 0:
        raise ValueError('Factorial is not defined for negative numbers.')
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result
'''

random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write('# A Python function to calculate factorial\n\n')
    f.write(source_code)

print(random_filename)