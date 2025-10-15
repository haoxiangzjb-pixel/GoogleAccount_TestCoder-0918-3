# Filtered DataFrame saved to this file

import pandas as pd

# DataFrame as a list of dictionaries (rows)
data_rows = [
    {
        "Name": "Bob",
        "Age": 30,
        "City": "London",
        "Salary": 60000
    },
    {
        "Name": "Charlie",
        "Age": 35,
        "City": "Paris",
        "Salary": 70000
    },
    {
        "Name": "Eve",
        "Age": 32,
        "City": "Sydney",
        "Salary": 65000
    },
    {
        "Name": "Grace",
        "Age": 31,
        "City": "Rome",
        "Salary": 68000
    }
]

# Create DataFrame from the saved data
filtered_data = pd.DataFrame(data_rows)

# End of file
