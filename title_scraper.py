import requests
from bs4 import BeautifulSoup
import random
import string
import os

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
    }
    
    for url in urls:
        try:
            response = requests.get(url, headers=headers)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.text, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page
        'https://example.com',
        'https://httpbin.org/json'   # This might not have a title
    ]
    
    print("Scraping page titles...")
    results = scrape_page_titles(urls)
    
    print("\nResults:")
    for item in results:
        print(f"URL: {item['url']}")
        print(f"Title: {item['title']}\n")
    
    # Generate random filename and save a simple version of this script
    random_filename = generate_random_filename()
    
    # Content for the new random-named script
    script_content = '''import requests
from bs4 import BeautifulSoup

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
    }
    
    for url in urls:
        try:
            response = requests.get(url, headers=headers)
            response.raise_for_status()
            
            soup = BeautifulSoup(response.text, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

# Example usage
if __name__ == "__main__":
    urls = ['https://example.com', 'https://httpbin.org/html']
    results = scrape_page_titles(urls)
    for item in results:
        print(f"URL: {item['url']}, Title: {item['title']}")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"New script saved as: {random_filename}")

if __name__ == "__main__":
    main()