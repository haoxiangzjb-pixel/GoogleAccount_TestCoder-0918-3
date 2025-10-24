import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def create_selenium_test_file():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Content of a basic Selenium test
    selenium_test_content = '''import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def run_selenium_test():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode for server environments
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    chrome_options.add_argument("--disable-gpu")
    
    # Initialize the Chrome driver
    # Note: This requires Chrome browser and ChromeDriver to be installed
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for the page to load
        time.sleep(2)
        
        # Verify that the page title contains "Google"
        assert "Google" in driver.title
        print("Successfully opened Google and verified the page title")
        
    finally:
        # Close the browser
        driver.quit()
        print("Browser closed")

if __name__ == "__main__":
    run_selenium_test()
'''
    
    # Write the selenium test to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(selenium_test_content)
    
    print(f"Selenium test saved to randomly named file: {random_filename}")
    print(f"Random filename generated: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_selenium_test_file()