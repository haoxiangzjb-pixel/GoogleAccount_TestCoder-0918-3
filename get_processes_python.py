import psutil
import random
import string
import os

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.txt'

# Get the list of processes
processes = psutil.process_iter(['pid', 'name', 'username', 'status'])

# Write the process list to the randomly named file
with open(random_name, 'w', encoding='utf-8') as f:
    f.write("Process List:\n")
    f.write(f"{'PID':<10} {'Name':<30} {'Username':<20} {'Status':<15}\n")
    f.write("-" * 80 + "\n")
    
    for process in processes:
        try:
            proc_info = process.info
            f.write(f"{proc_info['pid']:<10} {proc_info['name']:<30} {str(proc_info['username'])[:20]:<20} {proc_info['status']:<15}\n")
        except (psutil.NoSuchProcess, psutil.AccessDenied):
            # Skip processes that are no longer running or we don't have access to
            continue

print(f"Process list saved to {random_name}")