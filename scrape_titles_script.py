#!/usr/bin/env python3
"""
Script to scrape page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    titles = {}
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                titles[url] = title_tag.get_text().strip()
            else:
                titles[url] = "No title found"
                
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles[url] = f"Error: {e}"
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles[url] = f"Error: {e}"
    
    return titles

def generate_random_filename():
    """
    Generate a random Python filename
    
    Returns:
        str: Randomly generated .py filename
    """
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"scraped_titles_{random_chars}.py"

def main():
    # Example usage
    urls = [
        'https://www.python.org',
        'https://www.wikipedia.org',
        'https://www.github.com'
    ]
    
    print("Scraping page titles...")
    titles = scrape_page_titles(urls)
    
    print("\nScraped titles:")
    for url, title in titles.items():
        print(f"{url}: {title}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"\nSaving results to: {random_filename}")
    
    # Save the results to a file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write('# Scraped Page Titles\n\n')
        f.write('titles = {\n')
        for url, title in titles.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write('}\n')
    
    print(f"Results saved to {random_filename}")

if __name__ == "__main__":
    main()