import os
import random
import string

# Generate a random file name with .csv extension
random_file_name = ''.join(random.choices(string.ascii_letters + string.digits, k=12)) + '.csv'

# Create a dummy list of processes (as a placeholder since we can't run PowerShell)
dummy_processes_data = """Name,Id,Priority
python,1234,Normal
bash,5678,Idle
systemd,1,High
"""

# Write the dummy data to the file
with open(random_file_name, 'w') as f:
    f.write(dummy_processes_data)

print(f"Dummy process list exported to {random_file_name}")