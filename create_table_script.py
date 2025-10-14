import sqlite3
import random
import string

def random_string(length=10):
    """Generates a random string of lowercase letters."""
    return ''.join(random.choice(string.ascii_lowercase) for i in range(length))

def create_sqlite_table():
    # Generate a random database filename
    db_filename = f"example_{random_string()}.db"
    conn = sqlite3.connect(db_filename)
    cursor = conn.cursor()

    # Create a sample table
    table_name = f"table_{random_string()}"
    create_table_sql = f"""
    CREATE TABLE {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        age INTEGER,
        email TEXT UNIQUE
    );
    """
    cursor.execute(create_table_sql)
    conn.commit()
    print(f"Table '{table_name}' created successfully in database '{db_filename}'.")

    # Close the connection
    conn.close()

if __name__ == "__main__":
    create_sqlite_table()
