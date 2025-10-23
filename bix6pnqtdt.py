from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

def test_open_google():
    # Set up Chrome options (optional - for headless mode)
    chrome_options = Options()
    # chrome_options.add_argument('--headless')  # Uncomment to run in headless mode
    
    # Initialize the Chrome driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get('https://www.google.com')
        
        # Wait for a few seconds to see the page
        time.sleep(3)
        
        # Print the title of the page
        print(f'Page title: {driver.title}')
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == '__main__':
    test_open_google()
