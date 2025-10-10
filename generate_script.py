import sqlite3
import random
import string

def generate_random_filename():
  return ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

script_content = '''import sqlite3

# Connect to the SQLite database (or create it if it doesn't exist)
conn = sqlite3.connect('example.db')
cursor = conn.cursor()

# Create a table named 'users'
cursor.execute("""
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    age INTEGER
)
""")

# Commit the changes and close the connection
conn.commit()
conn.close()

print('Table \'users\' created successfully in example.db')
'''

# Generate a random filename
filename = generate_random_filename()
with open(filename, 'w') as f:
    f.write(script_content)

print(f'Python script generated: {filename}')