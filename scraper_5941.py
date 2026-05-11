#!/usr/bin/env python3
"""
Script to scrape page titles from URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup


def scrape_title(url):
    """
    Fetch a URL and extract the page title.
    
    Args:
        url (str): The URL to scrape.
        
    Returns:
        str or None: The page title if found, None otherwise.
    """
    try:
        response = requests.get(url, timeout=10)
        response.raise_for_status()
        
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        if title_tag and title_tag.string:
            return title_tag.string.strip()
        return None
        
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None


def main():
    # Example usage with sample URLs
    urls = [
        "https://www.example.com",
        "https://www.python.org",
    ]
    
    for url in urls:
        title = scrape_title(url)
        if title:
            print(f"URL: {url}")
            print(f"Title: {title}")
            print("-" * 40)
        else:
            print(f"Could not retrieve title for: {url}")


if __name__ == "__main__":
    main()
