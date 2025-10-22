import subprocess
import random
import string

# Generate a random filename
random_filename = "processes_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".txt"

# Get the list of processes using ps command (for Linux/Unix systems)
try:
    result = subprocess.run(['ps', 'aux'], capture_output=True, text=True, check=True)
    
    # Write the process list to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(result.stdout)
    
    print(f"Process list saved to {random_filename}")
except FileNotFoundError:
    # If ps command is not available, try with Windows command
    try:
        result = subprocess.run(['tasklist'], capture_output=True, text=True, check=True)
        
        # Write the process list to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(result.stdout)
        
        print(f"Process list saved to {random_filename}")
    except FileNotFoundError:
        print("Neither 'ps' nor 'tasklist' commands are available.")
        print("Could not retrieve process list.")