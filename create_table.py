import sqlite3
import random
import string

# Generate a random table name
def generate_random_name(length=8):
    return ''.join(random.choices(string.ascii_lowercase, k=length))

# Connect to a new or existing SQLite database
conn = sqlite3.connect('example.db')
cursor = conn.cursor()

# Create a table with a random name
table_name = generate_random_name()
cursor.execute(f'''
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        age INTEGER,
        email TEXT UNIQUE
    )
''')

print(f"Created table: {table_name}")

# Commit changes and close the connection
conn.commit()
conn.close()
