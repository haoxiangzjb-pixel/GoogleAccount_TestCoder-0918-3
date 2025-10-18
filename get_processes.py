import psutil
import csv
import random

# Get list of processes
processes = psutil.process_iter(['pid', 'name', 'username'])

# Generate a random filename
random_name = f"processes_{random.randint(1, 100000)}.csv"

# Write process information to CSV file
with open(random_name, 'w', newline='', encoding='utf-8') as csvfile:
    fieldnames = ['pid', 'name', 'username']
    writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
    
    writer.writeheader()
    for process in processes:
        try:
            # Write process info to CSV
            writer.writerow({
                'pid': process.info['pid'],
                'name': process.info['name'],
                'username': process.info['username']
            })
        except (psutil.NoSuchProcess, psutil.AccessDenied):
            # Handle cases where process terminates during iteration or access is denied
            pass

print(f"Process list saved to {random_name}")