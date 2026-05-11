#!/usr/bin/env python3
"""
Web scraper to extract page titles using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup


def scrape_page_title(url):
    """
    Scrape the title of a web page.

    Args:
        url (str): The URL of the page to scrape.

    Returns:
        str: The page title, or None if not found or on error.
    """
    try:
        response = requests.get(url, timeout=10)
        response.raise_for_status()
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text(strip=True)
        return None
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None


def main():
    """Main function to demonstrate scraping."""
    urls = [
        "https://www.example.com",
        "https://www.python.org",
    ]

    for url in urls:
        title = scrape_page_title(url)
        if title:
            print(f"Title of {url}: {title}")
        else:
            print(f"Could not retrieve title for {url}")


if __name__ == "__main__":
    main()
