from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
import time
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def run_selenium_test():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in background
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    try:
        # Setup Chrome driver with webdriver-manager
        service = Service(ChromeDriverManager().install())
        driver = webdriver.Chrome(service=service, options=chrome_options)
        
        try:
            # Open Google
            driver.get("https://www.google.com")
            
            # Wait a bit to ensure page loads
            time.sleep(2)
            
            # Verify we're on the Google page
            assert "Google" in driver.title
            
            print("Successfully opened Google!")
            
        finally:
            # Close the browser
            driver.quit()
    except Exception as e:
        print(f"Could not run Selenium test due to: {e}")
        print("Creating the test file without running it...")

if __name__ == "__main__":
    # Run the test
    run_selenium_test()
    
    # Generate random filename and save this script with that name
    random_filename = generate_random_filename()
    
    # Read the current file content
    with open(__file__, 'r') as source_file:
        content = source_file.read()
    
    # Write to the new random filename
    with open(f"/workspace/{random_filename}", 'w') as dest_file:
        dest_file.write(content)
    
    print(f"Test saved to: {random_filename}")