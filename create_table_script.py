import sqlite3
import random
import string

# Generate a random table name
def generate_random_table_name():
    letters = string.ascii_lowercase
    return 'table_' + ''.join(random.choice(letters) for i in range(8))

# Create a connection to the SQLite database (or create it if it doesn't exist)
conn = sqlite3.connect('example.db')

# Create a cursor object
cursor = conn.cursor()

# Generate a random table name
table_name = generate_random_table_name()

# Define the SQL command to create a table
create_table_sql = f'''
CREATE TABLE IF NOT EXISTS {table_name} (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    value REAL
);
'''

# Execute the SQL command
cursor.execute(create_table_sql)

# Commit the changes
conn.commit()

# Close the connection
conn.close()

print(f"Table '{table_name}' created successfully in 'example.db'.")