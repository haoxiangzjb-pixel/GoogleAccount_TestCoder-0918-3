from selenium import webdriver
from selenium.webdriver.firefox.options import Options
from webdriver_manager.firefox import GeckoDriverManager
from selenium.webdriver.firefox.service import Service
import time
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def run_selenium_test():
    # Setup Firefox options
    firefox_options = Options()
    firefox_options.add_argument("--headless")  # Run in headless mode for server environments
    
    # Initialize the driver
    service = Service(GeckoDriverManager().install())
    driver = webdriver.Firefox(service=service, options=firefox_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify that the page loaded by checking the title
        assert "Google" in driver.title
        print("Successfully opened Google!")
        
        # Wait a bit to ensure the page is loaded
        time.sleep(2)
        
        # Save the test code to a randomly named .py file
        random_filename = generate_random_filename()
        
        # The test code to save
        test_code = '''from selenium import webdriver
from selenium.webdriver.firefox.options import Options
from webdriver_manager.firefox import GeckoDriverManager
from selenium.webdriver.firefox.service import Service
import time

def test_open_google():
    # Setup Firefox options
    firefox_options = Options()
    firefox_options.add_argument("--headless")
    
    # Initialize the driver
    service = Service(GeckoDriverManager().install())
    driver = webdriver.Firefox(service=service, options=firefox_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify that the page loaded by checking the title
        assert "Google" in driver.title
        print("Successfully opened Google!")
        
        # Wait a bit to ensure the page is loaded
        time.sleep(2)
        
        print(f"Google page title: {driver.title}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()
'''
        
        # Write the test code to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(test_code)
        
        print(f"Test saved to {random_filename}")
        
        # Also print the title of the page as verification
        print(f"Google page title: {driver.title}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    run_selenium_test()