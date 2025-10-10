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
    # Open Google
    driver.get("https://www.google.com")

    # Wait for a few seconds to see the page
    time.sleep(5)

    # Example interaction: Find the search box (optional)
    search_box = driver.find_element(By.NAME, 'q')
    print(f"Found search box on {driver.current_url}")

    # Save a simple script to the random file
    script_content = '''# This is a generated Selenium script
print("Hello from the generated script!")
'''
    with open(random_filename, 'w') as f:
        f.write(script_content)

    print(f"Selenium test run successfully. Script saved to {random_filename}")

finally:
    # Close the browser
    driver.quit()
