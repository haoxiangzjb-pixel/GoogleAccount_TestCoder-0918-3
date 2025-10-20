#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urljoin, urlparse

def get_page_title(url):
    """
    Fetches the title of a webpage given its URL
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Get the title tag
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return f"No title found for {url}"
    except requests.RequestException as e:
        return f"Error fetching {url}: {str(e)}"
    except Exception as e:
        return f"Error parsing {url}: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrapes titles from multiple URLs
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = get_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    return results

def generate_random_filename(extension=".py"):
    """
    Generates a random filename with the given extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Scraping page titles...")
    results = scrape_multiple_pages(urls)
    
    print("\nScraping Results:")
    print("-" * 50)
    for url, title in results.items():
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Generate a random filename and save results
    random_filename = generate_random_filename(".txt")
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles:\n")
        f.write("="*50 + "\n")
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-"*50 + "\n")
    
    print(f"\nResults saved to: {random_filename}")

if __name__ == "__main__":
    main()