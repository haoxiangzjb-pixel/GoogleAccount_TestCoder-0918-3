from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
from webdriver_manager.chrome import ChromeDriverManager
import time
import random
import string

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
print(f"Generating test script: {random_filename}")

# Setup the Chrome driver using webdriver-manager
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service)

try:
    # Open Google
    driver.get("https://www.google.com")

    # Wait for the page to load
    time.sleep(2)

    # Get the page title
    title = driver.title
    print(f"Opened Google. Page title: {title}")

    # Example of interacting with an element (optional)
    # search_box = driver.find_element(By.NAME, 'q')
    # search_box.send_keys('Selenium test')
    
finally:
    # Close the browser
    driver.quit()

print(f"Test completed. Script saved as {random_filename}.")

# Write the current script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(open(__file__).read())
