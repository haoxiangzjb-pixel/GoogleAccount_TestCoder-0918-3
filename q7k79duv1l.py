import pandas as pd

# Recreating the filtered DataFrame
data = {
    'Name': ['Charlie', 'Eva'],
    'Age': [35, 32],
    'City': ['Paris', 'Berlin'],
    'Salary': [70000, 65000],
}
filtered_df = pd.DataFrame(data)
print(filtered_df)
