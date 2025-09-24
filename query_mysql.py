import mysql.connector
import uuid

# Configuration for database connection
config = {
    'user': 'your_username',
    'password': 'your_password',
    'host': 'localhost',  # or your host address
    'database': 'your_database',
    'raise_on_warnings': True
}

# Establish connection
cnx = mysql.connector.connect(**config)
cursor = cnx.cursor()

# Define your SELECT query
query = ("SELECT * FROM your_table LIMIT 5;")  # Replace with your actual query

# Execute the query
cursor.execute(query)

# Fetch all results
results = cursor.fetchall()

# Print results (or process them as needed)
for row in results:
    print(row)

# Close connections
cursor.close()
cnx.close()

# Generate a random filename
random_filename = f"output_{uuid.uuid4().hex}.txt"

# Optionally, save results to the randomly named file
with open(random_filename, 'w') as f:
    for row in results:
        f.write(str(row) + '\n')

print(f"Results also saved to {random_filename}")