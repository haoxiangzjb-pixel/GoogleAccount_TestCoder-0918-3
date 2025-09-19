import requests
from bs4 import BeautifulSoup
import random
import string

def generate_random_filename(length=10):
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(length))
    return f"{random_name}.py"

def scrape_page_title(url):
    """Scrape the title of a webpage"""
    try:
        response = requests.get(url)
        response.raise_for_status()
        soup = BeautifulSoup(response.content, 'html.parser')
        title = soup.title.string if soup.title else "No title found"
        return title.strip()
    except Exception as e:
        return f"Error: {str(e)}"

def save_script_with_random_name():
    """Save a copy of this script with a random filename"""
    import os
    import shutil
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Get current script path
    current_script = os.path.abspath(__file__)
    
    # Create new path
    new_path = os.path.join(os.path.dirname(current_script), random_filename)
    
    # Copy the script
    shutil.copy2(current_script, new_path)
    
    return random_filename

def main():
    # Example URLs to scrape (using more reliable ones)
    urls = [
        "https://example.com",
        "https://httpbin.org/",
        "https://www.python.org"
    ]
    
    print("Scraping page titles:")
    print("-" * 30)
    
    for url in urls:
        title = scrape_page_title(url)
        print(f"URL: {url}")
        print(f"Title: {title}")
        print()
    
    # Save this script with a random name
    random_name = save_script_with_random_name()
    print(f"Script saved with random name: {random_name}")

if __name__ == "__main__":
    # Generate a random filename for this script
    filename = generate_random_filename()
    print(f"This script was saved as: {filename}")
    main()