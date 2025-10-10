from selenium import webdriver
import time

driver = webdriver.Chrome() # This line will cause an error if run without proper setup

try:
    driver.get("https://www.google.com")
    time.sleep(2) # Reduced sleep time
    print("Page title is:", driver.title)
finally:
    driver.quit()
