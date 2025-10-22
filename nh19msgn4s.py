from selenium import webdriver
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
