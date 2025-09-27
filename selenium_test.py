from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Initialize the Chrome WebDriver
driver = webdriver.Chrome()

try:
    # Navigate to Google
    driver.get("https://www.google.com")

    # Wait for a moment to see the page load
    time.sleep(2)

    # Get the page title as an example of interaction
    title = driver.title
    print(f"Page title: {title}")

    # Example of saving a simple script to the random file
    with open(random_filename, 'w') as f:
        f.write('# This is a Selenium script generated randomly\n')
        f.write('print("Hello from the random file!")\n')

    print(f"Selenium script saved to {random_filename}")

finally:
    # Close the browser
    driver.quit()
