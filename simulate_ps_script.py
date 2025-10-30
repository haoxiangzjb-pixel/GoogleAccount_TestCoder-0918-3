import random
import string
from datetime import datetime

# Simulate the PowerShell Get-Service command by creating a mock list of services
mock_services = [
    "Service1 - Running",
    "Service2 - Running", 
    "Service3 - Running",
    "Service4 - Running",
    "Service5 - Running"
]

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".txt"

# Write the mock services to the randomly named file
with open(random_filename, 'w') as f:
    for service in mock_services:
        f.write(service + "\n")

print(f"Simulated running services saved to {random_filename}")