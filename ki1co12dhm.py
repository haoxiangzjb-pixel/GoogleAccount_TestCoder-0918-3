# Filtered DataFrame
import pandas as pd

filtered_data = [{'Name': 'Bob', 'Age': 30, 'City': 'London'}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris'}, {'Name': 'David', 'Age': 28, 'City': 'Tokyo'}]
df_from_file = pd.DataFrame(filtered_data)
print(df_from_file)
