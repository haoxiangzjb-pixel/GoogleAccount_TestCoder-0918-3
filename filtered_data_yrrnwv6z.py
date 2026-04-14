# Filtered DataFrame saved from Pandas script
import pandas as pd

data = {'Name': {2: 'Charlie', 3: 'David', 4: 'Eve'}, 'Age': {2: 35, 3: 40, 4: 45}, 'City': {2: 'Chicago', 3: 'Houston', 4: 'Phoenix'}, 'Salary': {2: 75000, 3: 80000, 4: 90000}}
filtered_df = pd.DataFrame(data)
print(filtered_df)
