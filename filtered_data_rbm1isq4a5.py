import pandas as pd

# Filtered DataFrame
data = [{'Name': 'Bob', 'Age': 30, 'City': 'London'}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris'}, {'Name': 'David', 'Age': 30, 'City': 'London'}]
df = pd.DataFrame(data)

# Save to CSV as an example of using the filtered data
df.to_csv('filtered_output.csv', index=False)

print("Filtered DataFrame saved to {df}.")
