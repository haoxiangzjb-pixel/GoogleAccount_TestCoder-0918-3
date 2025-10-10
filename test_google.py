from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Generate the content for the random file
script_content = '''from selenium import webdriver
driver = webdriver.Chrome()
driver.get("https://www.google.com")
input("Press Enter to close the browser...")
driver.quit()
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Selenium script content generated and saved to {random_filename}")
print("(Note: The actual browser automation part requires ChromeDriver, which is not configured in this environment.)")
