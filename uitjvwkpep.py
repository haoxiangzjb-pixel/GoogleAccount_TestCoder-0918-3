# This file was generated automatically
import pandas as pd
from io import StringIO

# Recreate the filtered DataFrame
data_csv = """Name,Age,City,Salary
Bob,32,London,75000
David,47,Tokyo,90000
"""

# Read the CSV data into a DataFrame
filtered_df = pd.read_csv(StringIO(data_csv))

# Display the DataFrame
print("Filtered DataFrame:")
print(filtered_df)
