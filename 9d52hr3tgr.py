# Filtered DataFrame saved to this file

import pandas as pd

# Data from filtered DataFrame
filtered_data = {'Name': ['Bob', 'Charlie', 'Frank', 'Grace', 'Henry'], 'Age': [30, 35, 40, 33, 29], 'City': ['London', 'Paris', 'Berlin', 'Madrid', 'Rome'], 'Salary': [60000, 70000, 80000, 65000, 58000]}

# Convert to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(df_filtered)
