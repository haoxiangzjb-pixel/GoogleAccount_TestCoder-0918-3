import pandas as pd

# Filtered DataFrame
data = {
    'Name': ['Bob', 'Charlie', 'David', 'Frank'],
    'Age': [30, 35, 28, 40],
    'City': ['London', 'Paris', 'New York', 'London'],
    'Salary': [60000, 70000, 55000, 80000],
}

filtered_df = pd.DataFrame(data)
print('Filtered DataFrame:')
print(filtered_df)
