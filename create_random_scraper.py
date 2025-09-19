import random
import string
import os

# Generate a random filename
random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
filename = f"scraper_{random_chars}.py"

# The scraper code we want to save
scraper_code = '''import requests
from bs4 import BeautifulSoup

def scrape_page_title(url):
    """Scrape the title of a webpage"""
    try:
        # Send GET request to the URL
        response = requests.get(url, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Extract the title
        title = soup.title.string if soup.title else "No title found"
        return title.strip()
    except Exception as e:
        return f"Error scraping {url}: {str(e)}"

def main():
    # Example URLs to scrape
    urls = [
        "https://www.python.org",
        "https://www.github.com",
        "https://stackoverflow.com",
        "https://www.wikipedia.org"
    ]
    
    print("Scraping page titles...")
    print("-" * 40)
    
    for url in urls:
        title = scrape_page_title(url)
        print(f"{url} -> {title}")

if __name__ == "__main__":
    main()
'''

# Save the code to the randomly named file
with open(filename, 'w') as f:
    f.write(scraper_code)

print(f"Scraper script saved to {filename}")

# Run the script to demonstrate it works
os.system(f"python {filename}")