import random
import string

# Define the Selenium test content as a string
selenium_script_content = '''from selenium import webdriver
import time

driver = webdriver.Chrome() # This line will cause an error if run without proper setup

try:
    driver.get("https://www.google.com")
    time.sleep(2) # Reduced sleep time
    print("Page title is:", driver.title)
finally:
    driver.quit()
'''

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(selenium_script_content)

print(f"Selenium test script has been written to {random_filename}")
