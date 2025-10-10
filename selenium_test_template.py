from selenium import webdriver
from selenium.webdriver.common.by import By
import time

def test_open_google():
    # Initialize the Chrome WebDriver
    # NOTE: This requires ChromeDriver to be installed and available in PATH,
    # or compatible with Selenium Manager.
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for a few seconds to see the page
        time.sleep(5)
        
        print("Successfully opened Google.")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()
