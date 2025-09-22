import sqlite3
import random
import string

def generate_random_name(length=8):
    """Generate a random string of fixed length"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for _ in range(length))

def create_database_and_table():
    # Generate a random database name
    db_name = generate_random_name() + ".db"
    
    # Connect to SQLite database (or create it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS employees (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            department TEXT NOT NULL,
            salary REAL
        )
    ''')
    
    # Insert sample data
    sample_data = [
        ("John Doe", "Engineering", 75000.0),
        ("Jane Smith", "Marketing", 65000.0),
        ("Mike Johnson", "Sales", 70000.0),
        ("Sarah Wilson", "HR", 60000.0)
    ]
    
    cursor.executemany(
        "INSERT INTO employees (name, department, salary) VALUES (?, ?, ?)",
        sample_data
    )
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Database '{db_name}' created with table 'employees'")
    return db_name

if __name__ == "__main__":
    create_database_and_table()