#!/usr/bin/env python3
"""
A simple web scraper to extract and print the titles of web pages.
"""

import requests
from bs4 import BeautifulSoup
import sys
import os


def get_page_title(url):
    """
    Fetches a web page and returns its title.
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No Title Found"
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None


def main():
    if len(sys.argv) < 2:
        print("Usage: python scrape_titles.py <url1> [url2] ...")
        sys.exit(1)

    urls = sys.argv[1:]
    print(f"Scraping titles for {len(urls)} URL(s)...")

    for url in urls:
        title = get_page_title(url)
        if title:
            print(f"URL: {url}\nTitle: {title}\n")


if __name__ == "__main__":
    main()