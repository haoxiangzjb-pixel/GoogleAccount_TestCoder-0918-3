# Filtered DataFrame Results
import pandas as pd

# Data from filtered DataFrame
data = {
    'Name': ['Bob', 'David'],
    'Age': [32, 47],
    'City': ['London', 'Tokyo'],
    'Salary': [85000, 120000],
}

filtered_df = pd.DataFrame(data)
print(filtered_df)
