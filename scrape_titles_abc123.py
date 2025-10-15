#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from URLs provided in a list or from a single URL.
"""

import requests
from bs4 import BeautifulSoup
import time
import random
import string

def generate_random_filename():
    """Generate a random filename with .txt extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_string}.txt"

def scrape_page_title(url):
    """Scrape the title from a single webpage"""
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        title = title_tag.get_text().strip() if title_tag else "No title found"
        
        return title
    except requests.RequestException as e:
        print(f"Error fetching {url}: {str(e)}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {str(e)}")
        return None

def scrape_multiple_pages(urls):
    """Scrape titles from multiple webpages"""
    results = {}
    
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        if title:
            results[url] = title
        # Be respectful to the server
        time.sleep(1)
    
    return results

def save_results_to_file(results, filename=None):
    """Save the scraped results to a file"""
    if not filename:
        filename = generate_random_filename()
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("=" * 50 + "\n\n")
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Results saved to {filename}")
    return filename

def main():
    # Example URLs to scrape - replace these with your target URLs
    urls = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",       # Example domain
        "https://httpbin.org/robots.txt"  # This will likely not have a title
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_multiple_pages(urls)
    
    if results:
        filename = save_results_to_file(results)
        print(f"Scraping completed. Results saved to {filename}")
        
        # Print results to console as well
        print("\nScraped Titles:")
        for url, title in results.items():
            print(f"{url} -> {title}")
    else:
        print("No titles were successfully scraped.")

if __name__ == "__main__":
    main()