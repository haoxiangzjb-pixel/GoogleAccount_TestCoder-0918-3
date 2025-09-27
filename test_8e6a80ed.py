from selenium import webdriver
from selenium.webdriver.chrome.service import Service

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")

    # Keep the browser open for a few seconds to observe
    import time
    time.sleep(5)

finally:
    # Close the browser
    driver.quit()