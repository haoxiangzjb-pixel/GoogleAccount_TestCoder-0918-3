import pandas as pd
from sqlalchemy import create_engine
import random
import string

# 1. Read CSV files into DataFrames
users_df = pd.read_csv('users.csv')
orders_df = pd.read_csv('orders.csv')

# 2. Create an in-memory SQLite database
engine = create_engine('sqlite:///:memory:', echo=False)

# 3. Write DataFrames to the database as tables
users_df.to_sql('users', con=engine, index=False, if_exists='replace')
orders_df.to_sql('orders', con=engine, index=False, if_exists='replace')

# 4. Define the SQL query to join the tables
query = """
SELECT users.name, users.email, orders.order_id, orders.product, orders.amount
FROM users
JOIN orders ON users.user_id = orders.user_id
ORDER BY users.name;
"""

# 5. Execute the query using pandas.read_sql
result_df = pd.read_sql(query, con=engine)

# 6. Print the result to the console
print("Query Result:")
print(result_df)

# 7. Generate a random filename
random_filename = "query_result_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".sql"

# 8. Save the SQL query itself to the randomly named .sql file
with open(random_filename, 'w') as f:
    f.write("-- SQL Query to join Users and Orders\n")
    f.write(query)
    f.write("\n-- End of Query\n")

print(f"\nSQL Query saved to: {random_filename}")

# 9. Also save the query result to a CSV file for reference
result_df.to_csv("query_result.csv", index=False)
print("Query result saved to: query_result.csv")