import random
import string

random_name = ''.join(random.choices(string.ascii_letters, k=10))
print(f"/workspace/{random_name}.py")